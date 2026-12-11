#!/usr/bin/env python3
"""
Bidirectional sync between the `zirkekpemim` and `formula` columns in
data/04-examples.psv using the word IDs and spellings in:
  - data/02-grammar.psv
  - data/03-roots.psv

Conventions:
  - Within a line, spaces separate orthographic chunks; hyphen `-` joins
    concatenated sub-tokens within a chunk (e.g. `MiEs` <-> `g07.01-g01.01`,
    `WolZomViMiOs.` <-> `r07.01-r05.14-g09.08-g07.01-g01.04-$D`).
  - Word syllables render in TitleCase in `zirkekpemim` (`Mi`, `Es`, `Xes`, `Wif`).
  - Starred grammar IDs (`*gXX.YY`) map to `x`-transformed grammar words
    (`CV -> CVx`, `VN -> xVN`).
  - Special tokens:
      `.`  <-> `$D`  (dash / period)
      `_`  <-> `$S`  (explicit empty glyph space)
      `\n` <-> `$N`  (line break, separated by ` $N ` in formula and `\n` in PSV)

Usage:
  python3 scripts/sync_examples.py to-formula
  python3 scripts/sync_examples.py to-text
"""

import argparse
import re
from pathlib import Path
from typing import Dict, List, Tuple

VOWELS = frozenset("aeiou")
CHUNK_TOKEN_RE = re.compile(r"_|\.|[A-Z][a-z]*|[a-z]+|[0-9]+|\S")

PUNCT_TO_CODE: Dict[str, str] = {
    ".": "$D",
    "_": "$S",
}
CODE_TO_PUNCT: Dict[str, str] = {
    "$D": ".",
    "PRD": ".",  # legacy alias accepted on read
    "$S": "_",
}


def load_psv(filepath: Path) -> Tuple[List[str], List[Dict[str, str]]]:
    lines = filepath.read_text(encoding="utf-8").splitlines()
    if not lines:
        return [], []
    fieldnames = [h.strip() for h in lines[0].split("|")]
    rows: List[Dict[str, str]] = []
    for line in lines[1:]:
        if not line.strip():
            continue
        parts = line.split("|")
        rows.append(
            {key: (parts[idx] if idx < len(parts) else "") for idx, key in enumerate(fieldnames)}
        )
    return fieldnames, rows


def star_grammar_spelling(spelling: str, word_id: str) -> str:
    """Convert CV -> CVx and VN -> xVN for starred grammar words."""
    if len(spelling) != 2:
        raise ValueError(
            f"Expected 2-letter grammar spelling for {word_id}, got {spelling!r}"
        )
    first_is_vowel = spelling[0] in VOWELS
    second_is_vowel = spelling[1] in VOWELS
    if not first_is_vowel and second_is_vowel:
        return f"{spelling}x"
    if first_is_vowel and not second_is_vowel:
        return f"x{spelling}"
    raise ValueError(
        f"Grammar spelling {spelling!r} ({word_id}) is neither CV nor VN"
    )


def build_lookup_tables(
    grammar_path: Path, roots_path: Path
) -> Tuple[Dict[str, str], Dict[str, str]]:
    """Build exact 1-to-1 lowercase_spelling->formula_id and formula_id->lowercase_spelling maps."""
    text_to_formula: Dict[str, str] = {}
    formula_to_text: Dict[str, str] = {}

    def register(text_token: str, formula_token: str) -> None:
        if text_token in text_to_formula:
            raise ValueError(
                f"Duplicate text token {text_token!r}: "
                f"{text_to_formula[text_token]!r} vs {formula_token!r}"
            )
        if formula_token in formula_to_text:
            raise ValueError(
                f"Duplicate formula token {formula_token!r}: "
                f"{formula_to_text[formula_token]!r} vs {text_token!r}"
            )
        text_to_formula[text_token] = formula_token
        formula_to_text[formula_token] = text_token

    _, grammar_rows = load_psv(grammar_path)
    for row in grammar_rows:
        word_id = row["id"].strip()
        spelling = row["spelling"].strip().lower()
        if not word_id or not spelling:
            continue
        register(spelling, word_id)
        starred_spelling = star_grammar_spelling(spelling, word_id)
        register(starred_spelling, f"*{word_id}")

    _, root_rows = load_psv(roots_path)
    for row in root_rows:
        word_id = row["id"].strip()
        spelling = row["spelling"].strip().lower()
        if not word_id or not spelling:
            continue
        register(spelling, word_id)

    return text_to_formula, formula_to_text


def text_to_formula_str(
    source_value: str, text_to_formula: Dict[str, str]
) -> Tuple[str, List[str]]:
    """Convert a zirkekpemim string (with optional \\n escapes) to a hyphen-grouped formula."""
    normalized = source_value.replace("\\n", "\n")
    raw_lines = normalized.split("\n")
    unknown: List[str] = []
    out_tokens: List[str] = []

    for line_idx, line in enumerate(raw_lines):
        if line_idx > 0:
            out_tokens.append("$N")
        for chunk in line.split():
            sub_codes: List[str] = []
            for raw_sub in CHUNK_TOKEN_RE.findall(chunk):
                if raw_sub in PUNCT_TO_CODE:
                    sub_codes.append(PUNCT_TO_CODE[raw_sub])
                    continue
                lookup = raw_sub.lower()
                mapped = text_to_formula.get(lookup)
                if mapped is None:
                    unknown.append(raw_sub)
                else:
                    sub_codes.append(mapped)
            if sub_codes:
                out_tokens.append("-".join(sub_codes))

    return " ".join(out_tokens), unknown


def formula_to_text_str(
    source_value: str, formula_to_text: Dict[str, str]
) -> Tuple[str, List[str]]:
    """Convert a hyphen-grouped formula string back to TitleCase zirkekpemim text."""
    lines: List[List[str]] = [[]]
    unknown: List[str] = []

    for chunk in source_value.split():
        if chunk == "$N":
            lines.append([])
            continue
        cur_parts: List[str] = []
        for part in chunk.split("-"):
            if not part:
                continue
            if part == "$N":
                if cur_parts:
                    lines[-1].append("".join(cur_parts))
                    cur_parts = []
                lines.append([])
            elif part in CODE_TO_PUNCT:
                cur_parts.append(CODE_TO_PUNCT[part])
            else:
                sp = formula_to_text.get(part)
                if sp is None:
                    unknown.append(part)
                else:
                    cur_parts.append(sp.capitalize())
        if cur_parts:
            lines[-1].append("".join(cur_parts))

    rendered = "\\n".join(" ".join(line_words) for line_words in lines)
    return rendered, unknown


def sync_examples(mode: str, quiet: bool = False) -> Tuple[int, int, int]:
    base_dir = Path(__file__).resolve().parent.parent
    grammar_path = base_dir / "data" / "02-grammar.psv"
    roots_path = base_dir / "data" / "03-roots.psv"
    examples_path = base_dir / "data" / "04-examples.psv"

    text_to_formula, formula_to_text = build_lookup_tables(grammar_path, roots_path)
    fieldnames, rows = load_psv(examples_path)

    updated = 0
    skipped_empty = 0
    errored = 0

    for idx, row in enumerate(rows, start=2):
        if mode == "to-formula":
            source_val = row.get("zirkekpemim", "").strip()
            if not source_val:
                skipped_empty += 1
                continue
            result, unknown = text_to_formula_str(source_val, text_to_formula)
            target_col = "formula"
        else:
            source_val = row.get("formula", "").strip()
            if not source_val:
                skipped_empty += 1
                continue
            result, unknown = formula_to_text_str(source_val, formula_to_text)
            target_col = "zirkekpemim"

        if unknown:
            errored += 1
            row_id = row.get("id", "").strip() or "<no-id>"
            bad = ", ".join(repr(t) for t in unknown)
            print(f"Error on line {idx} ({row_id}): unknown token(s) {bad}")
            continue

        row[target_col] = result
        updated += 1

    out_lines = ["|".join(fieldnames)]
    for row in rows:
        out_lines.append("|".join(row.get(k, "") for k in fieldnames))
    new_content = "\n".join(out_lines) + "\n"
    if not examples_path.exists() or examples_path.read_text(encoding="utf-8") != new_content:
        examples_path.write_text(new_content, encoding="utf-8")

    if not quiet:
        print(
            f"Done ({mode}): {updated} updated, "
            f"{skipped_empty} skipped (empty), {errored} errored."
        )
    return updated, skipped_empty, errored


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Sync zirkekpemim <-> formula in data/04-examples.psv."
    )
    parser.add_argument(
        "mode",
        choices=("to-formula", "to-text"),
        help=(
            "to-formula: overwrite formula from zirkekpemim; "
            "to-text: overwrite zirkekpemim from formula"
        ),
    )
    args = parser.parse_args()
    sync_examples(args.mode)


if __name__ == "__main__":
    main()
