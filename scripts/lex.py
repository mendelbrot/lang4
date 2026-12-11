#!/usr/bin/env python3
"""
lex.py — Lexicon & Category Refactoring CLI / Interactive Shell for zirkekpemim.

Supports atomic ID-remapped structural edits across:
  - data/01-categories.psv
  - data/02-grammar.psv
  - data/03-roots.psv
  - data/04-examples.psv
  - data/05-word-example-connections.psv
  - data/site-content/{pages,definitions/categories,definitions/words}/*.md

Run with arguments for one-shot CLI commands, or with no arguments for an
interactive `lex>` prompt (with readline history). See docs/lex.md for the full
manual reference.
"""

from __future__ import annotations

import random
import re
import shlex
import sys
from pathlib import Path
from typing import Dict, List, Optional, Set, Tuple

try:
    import readline  # noqa: F401 — enables arrow-key history in REPL
except ImportError:
    pass

import assign_sounds
import html_pipeline
import sync_examples

BASE_DIR = Path(__file__).resolve().parent.parent
DATA_DIR = BASE_DIR / "data"
CATEGORIES_PATH = DATA_DIR / "01-categories.psv"
GRAMMAR_PATH = DATA_DIR / "02-grammar.psv"
ROOTS_PATH = DATA_DIR / "03-roots.psv"
EXAMPLES_PATH = DATA_DIR / "04-examples.psv"
CONNECTIONS_PATH = DATA_DIR / "05-word-example-connections.psv"
CONTENT_DIR = DATA_DIR / "site-content"
CAT_DEFS_DIR = CONTENT_DIR / "definitions" / "categories"
WORD_DEFS_DIR = CONTENT_DIR / "definitions" / "words"

VALID_SHAPES = ("CV", "VN", "CVN")
ID_REF_RE = re.compile(r"\b([cgr]\d+\.\d+)\b")
CAT_ID_RE = re.compile(r"^c([12])\.(\d+)$", re.IGNORECASE)
WORD_ID_RE = re.compile(r"^([gr])(\d+)\.(\d+)$", re.IGNORECASE)


class LexError(Exception):
    """User-facing validation or command error."""


def slugify(text: str) -> str:
    return re.sub(r"[^a-z0-9]+", "-", text.lower()).strip("-") or "untitled"


def normalize_group(token: str) -> str:
    t = token.strip().lower()
    if t in ("c1", "1", "grammar"):
        return "c1"
    if t in ("c2", "2", "domain"):
        return "c2"
    raise LexError(f"Expected category group 'c1' or 'c2', got {token!r}")


def normalize_cat_id(token: str) -> str:
    t = token.strip().lower()
    if re.match(r"^c0?\d+$", t) and t not in ("c1", "c2"):
        num = int(t[1:])
        raise LexError(
            f"Ambiguous category {token!r}; specify major group 'c1.{num:02d}' or 'c2.{num:02d}'"
        )
    m = CAT_ID_RE.match(t)
    if not m:
        raise LexError(f"Invalid category ID {token!r} (expected format like 'c1.01' or 'c2.03')")
    return f"c{int(m.group(1))}.{int(m.group(2)):02d}"


def normalize_word_id(token: str) -> str:
    t = token.strip().lower()
    m = WORD_ID_RE.match(t)
    if not m:
        raise LexError(f"Invalid word ID {token!r} (expected format like 'g01.03' or 'r02.05')")
    return f"{m.group(1).lower()}{int(m.group(2)):02d}.{int(m.group(3)):02d}"


def is_word_id_like(token: str) -> bool:
    return bool(WORD_ID_RE.match(token.strip()))


def is_cat_id_like(token: str) -> bool:
    return bool(CAT_ID_RE.match(token.strip()))


def load_psv(path: Path) -> Tuple[List[str], List[Dict[str, str]]]:
    lines = path.read_text(encoding="utf-8").splitlines()
    if not lines:
        return [], []
    fieldnames = [h.strip() for h in lines[0].split("|")]
    rows: List[Dict[str, str]] = []
    for line in lines[1:]:
        if not line.strip():
            continue
        parts = line.split("|")
        row: Dict[str, str] = {}
        for idx, key in enumerate(fieldnames):
            val = parts[idx] if idx < len(parts) else ""
            if key in ("id", "category", "spelling", "type", "shape", "word", "example"):
                val = val.strip()
            row[key] = val
        rows.append(row)
    return fieldnames, rows


def save_psv(path: Path, fieldnames: List[str], rows: List[Dict[str, str]]) -> None:
    out_lines = ["|".join(fieldnames)]
    for row in rows:
        out_lines.append("|".join(str(row.get(k, "")).replace("\n", "\\n") for k in fieldnames))
    new_content = "\n".join(out_lines) + "\n"
    if path.exists() and path.read_text(encoding="utf-8") == new_content:
        return
    path.write_text(new_content, encoding="utf-8")


def remap_ids_in_text(text: str, id_map: Dict[str, str]) -> str:
    if not text or not id_map:
        return text
    return ID_REF_RE.sub(lambda m: id_map.get(m.group(1), m.group(1)), text)


def parse_md_id(md_path: Path) -> str:
    lines = md_path.read_text(encoding="utf-8").splitlines()
    if lines and lines[0].strip() == "---":
        for i in range(1, len(lines)):
            if lines[i].strip() == "---":
                break
            if ":" in lines[i]:
                k, v = lines[i].split(":", 1)
                if k.strip() == "id":
                    return v.strip()
    return md_path.stem.split("-", 1)[0]


def update_md_frontmatter_field(text: str, key: str, new_value: str) -> str:
    lines = text.splitlines()
    trailing_nl = text.endswith("\n")
    if lines and lines[0].strip() == "---":
        for i in range(1, len(lines)):
            if lines[i].strip() == "---":
                break
            if ":" in lines[i]:
                k, _ = lines[i].split(":", 1)
                if k.strip() == key:
                    lines[i] = f"{key}: {new_value}"
                    out = "\n".join(lines)
                    return out + ("\n" if trailing_nl else "")
    return text


def find_def_md(dirpath: Path, item_id: str) -> Optional[Path]:
    if not dirpath.exists():
        return None
    for md_path in sorted(dirpath.glob("*.md")):
        if parse_md_id(md_path) == item_id:
            return md_path
    return None


def validate_spelling_shape(spelling: str, shape: str) -> None:
    sp = spelling.strip().lower()
    onsets = set(assign_sounds.ONSETS)
    vowels = set(assign_sounds.VOWELS)
    codas = set(assign_sounds.CODAS)

    if shape == "CV":
        if len(sp) != 2 or sp[0] not in onsets or sp[1] not in vowels:
            raise LexError(
                f"Spelling {spelling!r} does not match shape CV "
                f"(C in {''.join(assign_sounds.ONSETS)}, V in {''.join(assign_sounds.VOWELS)})"
            )
    elif shape == "VN":
        if len(sp) != 2 or sp[0] not in vowels or sp[1] not in codas:
            raise LexError(
                f"Spelling {spelling!r} does not match shape VN "
                f"(V in {''.join(assign_sounds.VOWELS)}, N in {''.join(assign_sounds.CODAS)})"
            )
    elif shape == "CVN":
        if len(sp) != 3 or sp[0] not in onsets or sp[1] not in vowels or sp[2] not in codas:
            raise LexError(
                f"Spelling {spelling!r} does not match shape CVN "
                f"(C in {''.join(assign_sounds.ONSETS)}, V in {''.join(assign_sounds.VOWELS)}, "
                f"N in {''.join(assign_sounds.CODAS)})"
            )
    else:
        raise LexError(f"Unknown syllable shape {shape!r}")


class Workspace:
    """In-memory snapshot of categories and words with atomic remap & commit."""

    def __init__(self) -> None:
        self.cat_fields, cat_rows = load_psv(CATEGORIES_PATH)
        self.gram_fields, gram_rows = load_psv(GRAMMAR_PATH)
        self.root_fields, root_rows = load_psv(ROOTS_PATH)
        self.ex_fields, self.ex_rows = load_psv(EXAMPLES_PATH)
        self.conn_fields, self.conn_rows = load_psv(CONNECTIONS_PATH)

        self.c1_cats: List[Dict[str, object]] = []
        self.c2_cats: List[Dict[str, object]] = []
        cat_lookup: Dict[str, Dict[str, object]] = {}

        for row in cat_rows:
            cid = normalize_cat_id(row["id"])
            entry: Dict[str, object] = dict(row)
            entry["id"] = cid
            entry["_orig_id"] = cid
            entry["_words"] = []
            if cid.startswith("c1."):
                self.c1_cats.append(entry)
            else:
                self.c2_cats.append(entry)
            cat_lookup[cid] = entry

        for row in gram_rows + root_rows:
            wid = normalize_word_id(row["id"])
            cid = normalize_cat_id(row["category"])
            if cid not in cat_lookup:
                raise LexError(f"Word {wid} references non-existent category {cid}")
            w_entry: Dict[str, object] = dict(row)
            w_entry["id"] = wid
            w_entry["category"] = cid
            w_entry["_orig_id"] = wid
            cat_lookup[cid]["_words"].append(w_entry)

    def all_cats(self) -> List[Dict[str, object]]:
        return self.c1_cats + self.c2_cats

    def get_group_list(self, group: str) -> List[Dict[str, object]]:
        return self.c1_cats if group == "c1" else self.c2_cats

    def find_cat(self, cat_id: str) -> Tuple[List[Dict[str, object]], int, Dict[str, object]]:
        cid = normalize_cat_id(cat_id)
        group_list = self.c1_cats if cid.startswith("c1.") else self.c2_cats
        for idx, cat in enumerate(group_list):
            if cat["id"] == cid:
                return group_list, idx, cat
        raise LexError(f"Category {cid} not found")

    def find_word(self, word_id: str) -> Tuple[Dict[str, object], int, Dict[str, object]]:
        wid = normalize_word_id(word_id)
        for cat in self.all_cats():
            words: List[Dict[str, object]] = cat["_words"]  # type: ignore[assignment]
            for idx, w in enumerate(words):
                if w["id"] == wid:
                    return cat, idx, w
        raise LexError(f"Word {wid} not found")

    def find_id_references(
        self,
        target_ids: Set[str],
        exclude_def_ids: Optional[Set[str]] = None,
    ) -> List[str]:
        """Return human-readable descriptions of external references to target_ids."""
        exclude_defs = exclude_def_ids or set()
        refs: List[str] = []

        # 1. Examples (formula)
        for ex in self.ex_rows:
            formula = ex.get("formula", "")
            hits = sorted(set(ID_REF_RE.findall(formula)) & target_ids)
            if hits:
                refs.append(f"04-examples.psv:{ex['id']} formula references {', '.join(hits)}")

        # 2. Word-example connections
        for conn in self.conn_rows:
            w = conn.get("word", "")
            if w in target_ids:
                refs.append(
                    f"05-word-example-connections.psv links {w} -> {conn.get('example', '')}"
                )

        # 3. Other words' definitions / notes
        for cat in self.all_cats():
            if cat["id"] not in target_ids:
                notes_hits = sorted(set(ID_REF_RE.findall(str(cat.get("notes", "")))) & target_ids)
                if notes_hits:
                    refs.append(f"01-categories.psv:{cat['id']} notes references {', '.join(notes_hits)}")
            for w in cat["_words"]:  # type: ignore[union-attr]
                if w["id"] in target_ids:
                    continue
                text = f"{w.get('definition', '')} {w.get('notes', '')}"
                hits = sorted(set(ID_REF_RE.findall(text)) & target_ids)
                if hits:
                    refs.append(f"word {w['id']} ({w.get('short', '')}) references {', '.join(hits)}")

        # 4. Markdown files (excluding the deleted item's own definition file)
        if CONTENT_DIR.exists():
            for md_path in sorted(CONTENT_DIR.rglob("*.md")):
                if md_path.parent in (CAT_DEFS_DIR, WORD_DEFS_DIR):
                    owner_id = parse_md_id(md_path)
                    if owner_id in exclude_defs:
                        continue
                raw = md_path.read_text(encoding="utf-8")
                hits = sorted(set(ID_REF_RE.findall(raw)) & target_ids)
                if hits:
                    rel = md_path.relative_to(BASE_DIR)
                    refs.append(f"{rel} references {', '.join(hits)}")

        return refs

    def commit(
        self,
        deleted_cat_ids: Optional[Set[str]] = None,
        deleted_word_ids: Optional[Set[str]] = None,
    ) -> Tuple[Dict[str, str], Dict[str, str]]:
        """
        Renumber all categories and words sequentially, compute simultaneous
        old->new ID maps, and atomically update all PSVs and Markdown files.
        """
        del_cats = deleted_cat_ids or set()
        del_words = deleted_word_ids or set()

        # Remove definition .md files and connection rows for deleted items first
        for d_cid in del_cats:
            md_path = find_def_md(CAT_DEFS_DIR, d_cid)
            if md_path:
                md_path.unlink()
        for d_wid in del_words:
            md_path = find_def_md(WORD_DEFS_DIR, d_wid)
            if md_path:
                md_path.unlink()
        if del_words:
            self.conn_rows = [
                row for row in self.conn_rows if row.get("word", "") not in del_words
            ]

        cat_map: Dict[str, str] = {}
        word_map: Dict[str, str] = {}

        new_cat_rows: List[Dict[str, str]] = []
        new_gram_rows: List[Dict[str, str]] = []
        new_root_rows: List[Dict[str, str]] = []

        for major_num, group_list, word_prefix, target_word_rows in (
            (1, self.c1_cats, "g", new_gram_rows),
            (2, self.c2_cats, "r", new_root_rows),
        ):
            for cat_idx, cat in enumerate(group_list, start=1):
                new_cid = f"c{major_num}.{cat_idx:02d}"
                orig_cid = cat.get("_orig_id")
                if isinstance(orig_cid, str) and orig_cid != new_cid:
                    cat_map[orig_cid] = new_cid
                cat["id"] = new_cid

                words: List[Dict[str, object]] = cat["_words"]  # type: ignore[assignment]
                for w_idx, w in enumerate(words, start=1):
                    new_wid = f"{word_prefix}{cat_idx:02d}.{w_idx:02d}"
                    orig_wid = w.get("_orig_id")
                    if isinstance(orig_wid, str) and orig_wid != new_wid:
                        word_map[orig_wid] = new_wid
                    w["id"] = new_wid
                    w["category"] = new_cid
                    target_word_rows.append(
                        {k: str(w.get(k, "")) for k in self.gram_fields}
                    )

                new_cat_rows.append(
                    {k: str(cat.get(k, "")) for k in self.cat_fields}
                )

        combined_map: Dict[str, str] = {**cat_map, **word_map}

        # Remap inline ID references across PSV text columns, formulas, and connections
        if combined_map:
            for row in new_cat_rows:
                row["notes"] = remap_ids_in_text(row.get("notes", ""), combined_map)
            for row in new_gram_rows:
                row["definition"] = remap_ids_in_text(row.get("definition", ""), combined_map)
                row["notes"] = remap_ids_in_text(row.get("notes", ""), combined_map)
            for row in new_root_rows:
                row["definition"] = remap_ids_in_text(row.get("definition", ""), combined_map)
                row["notes"] = remap_ids_in_text(row.get("notes", ""), combined_map)
            for row in self.ex_rows:
                row["formula"] = remap_ids_in_text(row.get("formula", ""), combined_map)
            for row in self.conn_rows:
                old_w = row.get("word", "")
                if old_w in word_map:
                    row["word"] = word_map[old_w]

        # Save all 5 PSV files
        save_psv(CATEGORIES_PATH, self.cat_fields, new_cat_rows)
        save_psv(GRAMMAR_PATH, self.gram_fields, new_gram_rows)
        save_psv(ROOTS_PATH, self.root_fields, new_root_rows)
        save_psv(EXAMPLES_PATH, self.ex_fields, self.ex_rows)
        save_psv(CONNECTIONS_PATH, self.conn_fields, self.conn_rows)

        # Update all markdown content + two-phase rename definition files
        if combined_map and CONTENT_DIR.exists():
            self._remap_markdown_files(cat_map, word_map, combined_map)

        return cat_map, word_map

    def _remap_markdown_files(
        self,
        cat_map: Dict[str, str],
        word_map: Dict[str, str],
        combined_map: Dict[str, str],
    ) -> None:
        # 1. Static pages (content update only)
        pages_dir = CONTENT_DIR / "pages"
        if pages_dir.exists():
            for md_path in sorted(pages_dir.glob("*.md")):
                raw = md_path.read_text(encoding="utf-8")
                updated = remap_ids_in_text(raw, combined_map)
                if updated != raw:
                    md_path.write_text(updated, encoding="utf-8")

        # 2. Category and Word definition files (content update + two-phase filename rename)
        for defs_dir, item_map in ((CAT_DEFS_DIR, cat_map), (WORD_DEFS_DIR, word_map)):
            if not defs_dir.exists():
                continue
            staged_moves: List[Tuple[Path, Path]] = []
            for idx, md_path in enumerate(sorted(defs_dir.glob("*.md"))):
                orig_item_id = parse_md_id(md_path)
                raw = md_path.read_text(encoding="utf-8")
                updated = remap_ids_in_text(raw, combined_map)
                if updated != raw:
                    md_path.write_text(updated, encoding="utf-8")

                if orig_item_id in item_map:
                    new_id = item_map[orig_item_id]
                    parts = md_path.stem.split("-", 1)
                    slug_suffix = parts[1] if len(parts) > 1 else "entry"
                    final_path = defs_dir / f"{new_id}-{slug_suffix}.md"
                    if final_path != md_path:
                        tmp_path = defs_dir / f".__lex_tmp_{idx}_{final_path.name}"
                        md_path.rename(tmp_path)
                        staged_moves.append((tmp_path, final_path))

            for tmp_path, final_path in staged_moves:
                tmp_path.rename(final_path)


def parse_index_flag(args: List[str]) -> Tuple[Optional[int], List[str]]:
    """Extract `-i #` or `--index #` from args, returning (index, remaining_args)."""
    index_val: Optional[int] = None
    remaining: List[str] = []
    i = 0
    while i < len(args):
        tok = args[i]
        if tok in ("-i", "--index"):
            if i + 1 >= len(args):
                raise LexError(f"Flag {tok} requires an integer index")
            try:
                index_val = int(args[i + 1])
            except ValueError:
                raise LexError(f"Invalid index {args[i + 1]!r}; expected a 1-based integer")
            i += 2
        elif tok.startswith("-i") and len(tok) > 2 and tok[2:].isdigit():
            index_val = int(tok[2:])
            i += 1
        else:
            remaining.append(tok)
            i += 1
    return index_val, remaining


def parse_shape_flag(args: List[str]) -> Tuple[Optional[str], List[str]]:
    """Extract `-s SHAPE` or `--shape SHAPE` from args."""
    shape_val: Optional[str] = None
    remaining: List[str] = []
    i = 0
    while i < len(args):
        tok = args[i]
        if tok in ("-s", "--shape"):
            if i + 1 >= len(args):
                raise LexError(f"Flag {tok} requires a shape (CV, VN, or CVN)")
            s = args[i + 1].strip().upper()
            if s not in VALID_SHAPES:
                raise LexError(f"Invalid shape {args[i + 1]!r}; expected CV, VN, or CVN")
            shape_val = s
            i += 2
        else:
            remaining.append(tok)
            i += 1
    return shape_val, remaining


def parse_force_flag(args: List[str]) -> Tuple[bool, List[str]]:
    force = False
    remaining: List[str] = []
    for tok in args:
        if tok in ("-f", "--force"):
            force = True
        else:
            remaining.append(tok)
    return force, remaining


def confirm_prompt(prompt: str, interactive: bool) -> bool:
    if not interactive and not sys.stdin.isatty():
        return False
    try:
        ans = input(f"{prompt} [y/N]: ").strip().lower()
    except EOFError:
        return False
    return ans in ("y", "yes")


def print_remap_summary(cat_map: Dict[str, str], word_map: Dict[str, str]) -> None:
    if cat_map:
        sample = ", ".join(f"{k}->{v}" for k, v in list(cat_map.items())[:6])
        extra = f" (+{len(cat_map) - 6} more)" if len(cat_map) > 6 else ""
        print(f"  Remapped {len(cat_map)} categor{'y' if len(cat_map) == 1 else 'ies'}: {sample}{extra}")
    if word_map:
        sample = ", ".join(f"{k}->{v}" for k, v in list(word_map.items())[:6])
        extra = f" (+{len(word_map) - 6} more)" if len(word_map) > 6 else ""
        print(f"  Remapped {len(word_map)} word{'s' if len(word_map) != 1 else ''}: {sample}{extra}")


# ---------------------------------------------------------------------------
# Command Handlers
# ---------------------------------------------------------------------------


def cmd_list(args: List[str]) -> None:
    ws = Workspace()
    if not args:
        for label, group_cats in (("c1 (grammar)", ws.c1_cats), ("c2 (domain)", ws.c2_cats)):
            total_w = sum(len(c["_words"]) for c in group_cats)  # type: ignore[arg-type]
            print(f"{label} — {len(group_cats)} categories, {total_w} words:")
            for idx, c in enumerate(group_cats, start=1):
                w_count = len(c["_words"])  # type: ignore[arg-type]
                md_mark = " [md]" if find_def_md(CAT_DEFS_DIR, str(c["id"])) else ""
                print(
                    f"  {idx:2d}. {c['id']:<6} {str(c.get('shape', '')):<3}  "
                    f"{str(c.get('name', '')):<16} ({w_count} words){md_mark}"
                )
        return

    target = args[0].strip()
    if target.lower() in ("c1", "1", "grammar", "c2", "2", "domain"):
        grp = normalize_group(target)
        group_cats = ws.get_group_list(grp)
        for idx, c in enumerate(group_cats, start=1):
            w_count = len(c["_words"])  # type: ignore[arg-type]
            md_mark = " [md]" if find_def_md(CAT_DEFS_DIR, str(c["id"])) else ""
            print(
                f"  {idx:2d}. {c['id']:<6} {str(c.get('shape', '')):<3}  "
                f"{str(c.get('name', '')):<16} ({w_count} words){md_mark}"
            )
        return

    _, _, cat = ws.find_cat(target)
    words: List[Dict[str, object]] = cat["_words"]  # type: ignore[assignment]
    print(
        f"{cat['id']} — {cat.get('name', '')} "
        f"[type={cat.get('type', '')}, shape={cat.get('shape', '')}, {len(words)} words]:"
    )
    for idx, w in enumerate(words, start=1):
        sp = str(w.get("spelling", "")) or "—"
        rk = str(w.get("rank", "")) or "-"
        md_mark = " [md]" if find_def_md(WORD_DEFS_DIR, str(w["id"])) else ""
        print(
            f"  {idx:2d}. {str(w['id']):<7} {sp:<4} r{rk}  "
            f"{str(w.get('short', '')):<22}{md_mark}"
        )


def cmd_show(args: List[str]) -> None:
    if not args:
        raise LexError("Usage: show <cat_id | word_id>")
    ws = Workspace()
    target = args[0].strip()
    if is_cat_id_like(target):
        _, _, cat = ws.find_cat(target)
        md = find_def_md(CAT_DEFS_DIR, str(cat["id"]))
        print(f"Category {cat['id']}:")
        print(f"  name:  {cat.get('name', '')}")
        print(f"  type:  {cat.get('type', '')}")
        print(f"  shape: {cat.get('shape', '')}")
        print(f"  words: {len(cat['_words'])}")  # type: ignore[arg-type]
        print(f"  notes: {cat.get('notes', '')}")
        print(f"  md:    {md.relative_to(BASE_DIR) if md else '(none)'}")
    else:
        cat, _, w = ws.find_word(target)
        md = find_def_md(WORD_DEFS_DIR, str(w["id"]))
        print(f"Word {w['id']} (in {cat['id']} {cat.get('name', '')}, shape={cat.get('shape', '')}):")
        print(f"  spelling:   {w.get('spelling', '') or '(empty)'}")
        print(f"  short:      {w.get('short', '')}")
        print(f"  rank:       {w.get('rank', '')}")
        print(f"  tags:       {w.get('tags', '')}")
        print(f"  definition: {w.get('definition', '')}")
        print(f"  notes:      {w.get('notes', '')}")
        print(f"  md:         {md.relative_to(BASE_DIR) if md else '(none)'}")


def cmd_add_word(args: List[str]) -> None:
    idx_val, rest = parse_index_flag(args)
    if not rest:
        raise LexError("Usage: add word <cat_id> [short] [-i #]")
    ws = Workspace()
    _, _, cat = ws.find_cat(rest[0])
    short_val = " ".join(rest[1:]).strip()
    words: List[Dict[str, object]] = cat["_words"]  # type: ignore[assignment]

    insert_pos = len(words) if idx_val is None else idx_val - 1
    if insert_pos < 0 or insert_pos > len(words):
        raise LexError(
            f"Index {idx_val} out of range for {cat['id']} (valid: 1..{len(words) + 1})"
        )

    new_word: Dict[str, object] = {
        "id": "",
        "category": str(cat["id"]),
        "spelling": "",
        "rank": "",
        "tags": "",
        "short": short_val,
        "definition": "",
        "notes": "",
        "_orig_id": None,
    }
    words.insert(insert_pos, new_word)
    cat_map, word_map = ws.commit()
    label = f" ({short_val!r})" if short_val else ""
    print(f"Added word {new_word['id']}{label} in {cat['id']} ({cat.get('name', '')}).")
    print_remap_summary(cat_map, word_map)


def cmd_add_cat(args: List[str]) -> None:
    idx_val, rest = parse_index_flag(args)
    shape_val, rest = parse_shape_flag(rest)
    if not rest:
        raise LexError("Usage: add cat <c1|c2> [name] [-i #] [-s CV|VN|CVN]")

    ws = Workspace()
    grp = normalize_group(rest[0])
    name_val = " ".join(rest[1:]).strip()
    group_list = ws.get_group_list(grp)

    default_shape = "CV" if grp == "c1" else "CVN"
    chosen_shape = shape_val or default_shape
    cat_type = "grammar" if grp == "c1" else "domain"

    insert_pos = len(group_list) if idx_val is None else idx_val - 1
    if insert_pos < 0 or insert_pos > len(group_list):
        raise LexError(
            f"Index {idx_val} out of range for {grp} (valid: 1..{len(group_list) + 1})"
        )

    new_cat: Dict[str, object] = {
        "id": "",
        "type": cat_type,
        "shape": chosen_shape,
        "name": name_val,
        "notes": "",
        "_orig_id": None,
        "_words": [],
    }
    group_list.insert(insert_pos, new_cat)
    cat_map, word_map = ws.commit()
    label = f" ({name_val!r})" if name_val else ""
    print(f"Added category {new_cat['id']}{label} [type={cat_type}, shape={chosen_shape}].")
    print_remap_summary(cat_map, word_map)


def _clean_arrow_tokens(tokens: List[str]) -> List[str]:
    cleaned: List[str] = []
    for t in tokens:
        if t == "->":
            continue
        if "->" in t:
            parts = [p for p in t.split("->") if p]
            cleaned.extend(parts)
        else:
            cleaned.append(t)
    return cleaned


def cmd_move_cat(args: List[str]) -> None:
    cleaned = _clean_arrow_tokens(args)
    ws = Workspace()

    if len(cleaned) == 2 and is_cat_id_like(cleaned[0]):
        group_list, from_zero, cat = ws.find_cat(cleaned[0])
        grp = "c1" if str(cat["id"]).startswith("c1.") else "c2"
        from_idx = from_zero + 1
        to_str = cleaned[1]
    elif len(cleaned) == 3:
        grp = normalize_group(cleaned[0])
        group_list = ws.get_group_list(grp)
        try:
            from_idx = int(cleaned[1])
        except ValueError:
            raise LexError(f"Invalid source index {cleaned[1]!r}")
        to_str = cleaned[2]
    else:
        raise LexError("Usage: move cat <c1|c2> <from_idx> [->] <to_idx>  (or: move cat <cat_id> [->] <to_idx>)")

    try:
        to_idx = int(to_str)
    except ValueError:
        raise LexError(f"Invalid target index {to_str!r}")

    n = len(group_list)
    if not (1 <= from_idx <= n) or not (1 <= to_idx <= n):
        raise LexError(f"Indices must be within 1..{n} for {grp}")
    if from_idx == to_idx:
        print("Source and target positions are identical; nothing to change.")
        return

    moved = group_list.pop(from_idx - 1)
    orig_id = moved["id"]
    group_list.insert(to_idx - 1, moved)
    cat_map, word_map = ws.commit()
    print(f"Moved category {orig_id} ({moved.get('name', '')}) -> {moved['id']} (position {to_idx}).")
    print_remap_summary(cat_map, word_map)


def cmd_move_word(args: List[str]) -> None:
    cleaned = _clean_arrow_tokens(args)
    ws = Workspace()

    if len(cleaned) == 2 and is_word_id_like(cleaned[0]):
        cat, from_zero, _ = ws.find_word(cleaned[0])
        from_idx = from_zero + 1
        to_str = cleaned[1]
    elif len(cleaned) == 3:
        _, _, cat = ws.find_cat(cleaned[0])
        try:
            from_idx = int(cleaned[1])
        except ValueError:
            raise LexError(f"Invalid source index {cleaned[1]!r}")
        to_str = cleaned[2]
    else:
        raise LexError(
            "Usage: move word <cat_id> <from_idx> [->] <to_idx>  (or: move word <word_id> [->] <to_idx>)"
        )

    try:
        to_idx = int(to_str)
    except ValueError:
        raise LexError(f"Invalid target index {to_str!r}")

    words: List[Dict[str, object]] = cat["_words"]  # type: ignore[assignment]
    n = len(words)
    if not (1 <= from_idx <= n) or not (1 <= to_idx <= n):
        raise LexError(f"Indices must be within 1..{n} for {cat['id']}")
    if from_idx == to_idx:
        print("Source and target positions are identical; nothing to change.")
        return

    moved = words.pop(from_idx - 1)
    orig_id = moved["id"]
    words.insert(to_idx - 1, moved)
    cat_map, word_map = ws.commit()
    print(f"Moved word {orig_id} ({moved.get('short', '')}) -> {moved['id']} in {cat['id']}.")
    print_remap_summary(cat_map, word_map)


def cmd_transfer_word(args: List[str]) -> None:
    idx_val, cleaned = parse_index_flag(_clean_arrow_tokens(args))
    if len(cleaned) != 2:
        raise LexError("Usage: transfer word <word_id> <target_cat_id> [-i #]")

    ws = Workspace()
    src_cat, src_zero, word = ws.find_word(cleaned[0])
    _, _, dst_cat = ws.find_cat(cleaned[1])

    if src_cat["id"] == dst_cat["id"]:
        raise LexError(
            f"Word {word['id']} is already in {dst_cat['id']}; use 'move word' to reorder within a category."
        )

    src_shape = str(src_cat.get("shape", "")).upper()
    dst_shape = str(dst_cat.get("shape", "")).upper()
    if src_shape != dst_shape:
        raise LexError(
            f"Cannot transfer {word['id']} from {src_cat['id']} (shape={src_shape}) "
            f"to {dst_cat['id']} (shape={dst_shape}): syllable shapes must match."
        )

    src_words: List[Dict[str, object]] = src_cat["_words"]  # type: ignore[assignment]
    dst_words: List[Dict[str, object]] = dst_cat["_words"]  # type: ignore[assignment]

    insert_pos = len(dst_words) if idx_val is None else idx_val - 1
    if insert_pos < 0 or insert_pos > len(dst_words):
        raise LexError(
            f"Index {idx_val} out of range for {dst_cat['id']} (valid: 1..{len(dst_words) + 1})"
        )

    orig_id = word["id"]
    src_words.pop(src_zero)
    dst_words.insert(insert_pos, word)
    cat_map, word_map = ws.commit()
    print(
        f"Transferred {orig_id} ({word.get('short', '')}) "
        f"from {src_cat['id']} -> {word['id']} in {dst_cat['id']} ({dst_cat.get('name', '')})."
    )
    print_remap_summary(cat_map, word_map)


def _collect_other_spellings(ws: Workspace, exclude_word_id: str) -> Dict[str, str]:
    """Map every occupied spelling (and x-transformed spelling) -> owner word_id."""
    taken: Dict[str, str] = {}
    vowels = set(assign_sounds.VOWELS)
    for cat in ws.all_cats():
        shape = str(cat.get("shape", "")).upper()
        for w in cat["_words"]:  # type: ignore[union-attr]
            wid = str(w["id"])
            if wid == exclude_word_id:
                continue
            sp = str(w.get("spelling", "")).strip().lower()
            if not sp:
                continue
            taken[sp] = wid
            if shape in ("CV", "VN") and len(sp) == 2:
                x_sp = f"{sp}x" if sp[0] not in vowels else f"x{sp}"
                taken[x_sp] = f"*{wid}"
    return taken


def _deal_candidates(
    shape: str,
    tags_str: str,
    taken: Set[str],
    cat_existing: Set[str],
    k: int = 8,
) -> List[str]:
    tags = assign_sounds.parse_tags(tags_str)
    if shape == "CV":
        base_pool = [c + v for c in assign_sounds.ONSETS for v in assign_sounds.VOWELS]
        pool = [w for w in base_pool if w not in taken]
        scores = {w: assign_sounds.score_grammar(w, "CV", tags) for w in pool}
    elif shape == "VN":
        base_pool = [v + n for v in assign_sounds.VOWELS for n in assign_sounds.CODAS]
        pool = [w for w in base_pool if w not in taken]
        scores = {w: assign_sounds.score_grammar(w, "VN", tags) for w in pool}
    elif shape == "CVN":
        base_pool = [
            c + v + n
            for c in assign_sounds.ONSETS
            for v in assign_sounds.VOWELS
            for n in assign_sounds.CODAS
        ]
        pool = [
            w
            for w in base_pool
            if w not in taken and not assign_sounds.is_too_similar_in_category(w, cat_existing)
        ]
        if len(pool) < k:
            pool = [w for w in base_pool if w not in taken]
        scores = {w: assign_sounds.score_cvn(w[0], w[1], w[2], tags) for w in pool}
    else:
        raise LexError(f"Unsupported shape {shape!r}")

    if not pool:
        raise LexError(f"No unused {shape} spellings remaining!")

    avail = list(pool)
    picked: List[str] = []
    count = min(k, len(avail))
    for _ in range(count):
        weights = [scores[w] for w in avail]
        choice = random.choices(avail, weights=weights, k=1)[0]
        picked.append(choice)
        avail.remove(choice)
    return picked


def cmd_rename_word(args: List[str], interactive: bool) -> None:
    new_short: Optional[str] = None
    rest: List[str] = []
    i = 0
    while i < len(args):
        if args[i] == "--short":
            if i + 1 >= len(args):
                raise LexError("Flag --short requires a new short label")
            new_short = args[i + 1].strip()
            i += 2
        else:
            rest.append(args[i])
            i += 1

    if not rest or len(rest) > 2:
        raise LexError("Usage: rename word <word_id> [new_spelling] [--short <new_short>]")

    ws = Workspace()
    cat, _, word = ws.find_word(rest[0])
    wid = str(word["id"])
    shape = str(cat.get("shape", "")).upper()
    taken = _collect_other_spellings(ws, wid)

    explicit_sp = rest[1].strip().lower() if len(rest) == 2 else None
    chosen_sp: Optional[str] = None

    if explicit_sp is not None:
        validate_spelling_shape(explicit_sp, shape)
        if explicit_sp in taken:
            raise LexError(
                f"Spelling {explicit_sp!r} is already used by {taken[explicit_sp]}"
            )
        chosen_sp = explicit_sp
    elif new_short is None:
        # Interactive candidate picker
        cat_existing = {
            str(w.get("spelling", "")).strip().lower()
            for w in cat["_words"]  # type: ignore[union-attr]
            if str(w["id"]) != wid and str(w.get("spelling", "")).strip()
        }
        cur_sp = str(word.get("spelling", "")) or "(empty)"
        tags_str = str(word.get("tags", ""))
        while True:
            hand = _deal_candidates(shape, tags_str, set(taken.keys()), cat_existing, k=8)
            print(
                f"Candidates for {wid} ({word.get('short', '')}) "
                f"[shape={shape}, current={cur_sp}, tags={tags_str or 'none'}]:"
            )
            formatted = "  ".join(f"[{idx}] {cand:<3}" for idx, cand in enumerate(hand, start=1))
            print(f"  {formatted}")
            try:
                ans = input("Pick [1-8], [r]eroll, [c]ustom spelling, or [q]uit: ").strip().lower()
            except EOFError:
                print("\nCancelled.")
                return
            if ans in ("q", "quit", ""):
                print("Cancelled.")
                return
            if ans in ("r", "reroll"):
                continue
            if ans in ("c", "custom"):
                try:
                    custom = input(f"Enter new {shape} spelling: ").strip().lower()
                except EOFError:
                    return
                validate_spelling_shape(custom, shape)
                if custom in taken:
                    print(f"  Collision: {custom!r} is already used by {taken[custom]}.")
                    continue
                chosen_sp = custom
                break
            if ans.isdigit() and 1 <= int(ans) <= len(hand):
                chosen_sp = hand[int(ans) - 1]
                break
            # Also allow typing a valid spelling directly at the prompt
            try:
                validate_spelling_shape(ans, shape)
                if ans in taken:
                    print(f"  Collision: {ans!r} is already used by {taken[ans]}.")
                    continue
                chosen_sp = ans
                break
            except LexError:
                print("  Invalid selection.")

    old_sp = str(word.get("spelling", ""))
    old_short = str(word.get("short", ""))

    if chosen_sp is not None:
        word["spelling"] = chosen_sp
    if new_short is not None:
        word["short"] = new_short

    ws.commit()

    if new_short is not None and new_short != old_short:
        md_path = find_def_md(WORD_DEFS_DIR, wid)
        if md_path:
            updated_text = update_md_frontmatter_field(
                md_path.read_text(encoding="utf-8"), "short", new_short
            )
            md_path.write_text(updated_text, encoding="utf-8")
            new_md_path = WORD_DEFS_DIR / f"{wid}-{slugify(new_short)}.md"
            if new_md_path != md_path:
                md_path.rename(new_md_path)
                print(f"  Renamed definition file -> {new_md_path.relative_to(BASE_DIR)}")

    if chosen_sp is not None and chosen_sp != old_sp:
        updated_ex, _, err_ex = sync_examples.sync_examples("to-text", quiet=True)
        print(f"Renamed {wid} spelling: {old_sp or '(empty)'!r} -> {chosen_sp!r}.")
        if updated_ex:
            print(f"  Synced {updated_ex} example(s) in 04-examples.psv.")
        if err_ex:
            print(f"  Warning: {err_ex} example(s) had unknown formula tokens during sync.")
    if new_short is not None and new_short != old_short:
        print(f"Updated {wid} short: {old_short!r} -> {new_short!r}.")


def cmd_rename_cat(args: List[str]) -> None:
    shape_val, rest = parse_shape_flag(args)
    if len(rest) < 2 and shape_val is None:
        raise LexError("Usage: rename cat <cat_id> <new_name> [-s CV|VN|CVN]")

    ws = Workspace()
    _, _, cat = ws.find_cat(rest[0])
    cid = str(cat["id"])
    new_name = " ".join(rest[1:]).strip() if len(rest) >= 2 else str(cat.get("name", ""))
    old_name = str(cat.get("name", ""))
    old_shape = str(cat.get("shape", "")).upper()

    if shape_val and shape_val != old_shape:
        words: List[Dict[str, object]] = cat["_words"]  # type: ignore[assignment]
        non_empty = [w for w in words if str(w.get("spelling", "")).strip()]
        if non_empty:
            raise LexError(
                f"Cannot change shape of {cid} from {old_shape} to {shape_val}: "
                f"{len(non_empty)} word(s) already have {old_shape} spellings."
            )
        cat["shape"] = shape_val

    cat["name"] = new_name
    ws.commit()

    if new_name != old_name:
        md_path = find_def_md(CAT_DEFS_DIR, cid)
        if md_path:
            updated_text = update_md_frontmatter_field(
                md_path.read_text(encoding="utf-8"), "name", new_name
            )
            md_path.write_text(updated_text, encoding="utf-8")
            new_md_path = CAT_DEFS_DIR / f"{cid}-{slugify(new_name)}.md"
            if new_md_path != md_path:
                md_path.rename(new_md_path)
                print(f"  Renamed definition file -> {new_md_path.relative_to(BASE_DIR)}")
        print(f"Renamed category {cid}: {old_name!r} -> {new_name!r}.")
    if shape_val and shape_val != old_shape:
        print(f"Updated category {cid} shape: {old_shape} -> {shape_val}.")


def cmd_delete_word(args: List[str], interactive: bool) -> None:
    force, rest = parse_force_flag(args)
    if len(rest) != 1:
        raise LexError("Usage: delete word <word_id> [-f|--force]")

    ws = Workspace()
    cat, idx, word = ws.find_word(rest[0])
    wid = str(word["id"])
    md_path = find_def_md(WORD_DEFS_DIR, wid)
    refs = ws.find_id_references({wid}, exclude_def_ids={wid})

    if not force and (refs or md_path):
        if refs:
            print(f"References to {wid} ({word.get('short', '')}):")
            for r in refs:
                print(f"  - {r}")
        if md_path:
            print(f"Definition file exists: {md_path.relative_to(BASE_DIR)}")
        if not confirm_prompt(
            f"Delete word {wid} ({word.get('spelling', '') or 'blank'} — {word.get('short', '')})?",
            interactive,
        ):
            raise LexError(f"Aborted deletion of {wid} (pass -f/--force to confirm).")

    words: List[Dict[str, object]] = cat["_words"]  # type: ignore[assignment]
    words.pop(idx)
    cat_map, word_map = ws.commit(deleted_word_ids={wid})
    print(f"Deleted word {wid} ({word.get('short', '')}) from {cat['id']}.")
    print_remap_summary(cat_map, word_map)
    if any("04-examples.psv" in r or ".md" in r for r in refs):
        print("  Note: review any remaining formula or prose references listed above.")


def cmd_delete_cat(args: List[str], interactive: bool) -> None:
    force, rest = parse_force_flag(args)
    if len(rest) != 1:
        raise LexError("Usage: delete cat <cat_id> [-f|--force]")

    ws = Workspace()
    group_list, idx, cat = ws.find_cat(rest[0])
    cid = str(cat["id"])
    words: List[Dict[str, object]] = cat["_words"]  # type: ignore[assignment]
    child_wids = {str(w["id"]) for w in words}
    all_target_ids = {cid} | child_wids
    refs = ws.find_id_references(all_target_ids, exclude_def_ids=all_target_ids)

    if not force and (words or refs):
        if words:
            print(f"Category {cid} ({cat.get('name', '')}) is non-empty ({len(words)} words).")
        if refs:
            print(f"External references to {cid} or its words:")
            for r in refs[:12]:
                print(f"  - {r}")
            if len(refs) > 12:
                print(f"  ... (+{len(refs) - 12} more)")
        if not confirm_prompt(
            f"Delete category {cid} ({cat.get('name', '')}) and all {len(words)} word(s)?",
            interactive,
        ):
            raise LexError(
                f"Refusing to delete category {cid} without confirmation (pass -f/--force to confirm)."
            )

    group_list.pop(idx)
    cat_map, word_map = ws.commit(deleted_cat_ids={cid}, deleted_word_ids=child_wids)
    print(f"Deleted category {cid} ({cat.get('name', '')}) and {len(words)} word(s).")
    print_remap_summary(cat_map, word_map)


HELP_TEXT = """\
Commands:
  list [c1 | c2 | <cat_id>]                         List categories or words in a category
  show <cat_id | word_id>                           Show full details & file paths for an item
  add word <cat_id> [short] [-i #]                  Add a blank word (append or insert at 1-based -i)
  add cat <c1|c2> [name] [-i #] [-s CV|VN|CVN]      Add a category in c1 or c2
  move word <cat_id> <from_idx> [->] <to_idx>       Reorder a word within its category
  move cat <c1|c2> <from_idx> [->] <to_idx>         Reorder a category within c1 or c2
  transfer word <word_id> <target_cat_id> [-i #]    Move a word to another category of matching shape
  rename word <word_id> [spelling] [--short <str>]  Set/pick spelling (and/or update short & .md file)
  rename cat <cat_id> <new_name> [-s CV|VN|CVN]     Rename category (and its .md file)
  delete word <word_id> [-f]                        Delete word, remove .md/connections, close ID gap
  delete cat <cat_id> [-f]                          Delete category (must be empty unless confirmed/-f)
  sync <to-formula | to-text>                       Sync 04-examples.psv zirkekpemim <-> formula
  build                                             Run full glyph + HTML site build pipeline
  help                                              Show this command summary
  quit / exit                                       Exit interactive prompt
"""


def dispatch(tokens: List[str], interactive: bool = False) -> bool:
    """Execute one tokenized command. Returns False if REPL should exit."""
    if not tokens:
        return True
    verb = tokens[0].lower()
    rest = tokens[1:]

    if verb in ("quit", "exit", "q"):
        return False
    if verb in ("help", "h", "?", "--help", "-h"):
        print(HELP_TEXT.rstrip())
        return True
    if verb in ("list", "ls"):
        cmd_list(rest)
        return True
    if verb == "show":
        cmd_show(rest)
        return True
    if verb == "build":
        html_pipeline.main()
        return True
    if verb == "sync":
        if len(rest) != 1 or rest[0] not in ("to-formula", "to-text"):
            raise LexError("Usage: sync <to-formula | to-text>")
        sync_examples.sync_examples(rest[0])
        return True

    if verb == "add":
        if not rest:
            raise LexError("Usage: add <word|cat> ...")
        noun = rest[0].lower()
        if noun == "word":
            cmd_add_word(rest[1:])
        elif noun in ("cat", "category"):
            cmd_add_cat(rest[1:])
        else:
            raise LexError(f"Unknown add target {rest[0]!r}; expected 'word' or 'cat'")
        return True

    if verb == "move":
        if not rest:
            raise LexError("Usage: move <word|cat> ...")
        noun = rest[0].lower()
        if noun == "word":
            cmd_move_word(rest[1:])
        elif noun in ("cat", "category"):
            cmd_move_cat(rest[1:])
        else:
            raise LexError(f"Unknown move target {rest[0]!r}; expected 'word' or 'cat'")
        return True

    if verb == "transfer":
        if not rest:
            raise LexError("Usage: transfer word <word_id> <target_cat_id> [-i #]")
        noun = rest[0].lower()
        if noun == "word":
            cmd_transfer_word(rest[1:])
        else:
            raise LexError("Usage: transfer word <word_id> <target_cat_id> [-i #]")
        return True

    if verb == "rename":
        if not rest:
            raise LexError("Usage: rename <word|cat> ...")
        noun = rest[0].lower()
        if noun == "word":
            cmd_rename_word(rest[1:], interactive=interactive)
        elif noun in ("cat", "category"):
            cmd_rename_cat(rest[1:])
        else:
            raise LexError(f"Unknown rename target {rest[0]!r}; expected 'word' or 'cat'")
        return True

    if verb in ("delete", "del", "rm"):
        if not rest:
            raise LexError("Usage: delete <word|cat> ...")
        noun = rest[0].lower()
        if noun == "word":
            cmd_delete_word(rest[1:], interactive=interactive)
        elif noun in ("cat", "category"):
            cmd_delete_cat(rest[1:], interactive=interactive)
        else:
            raise LexError(f"Unknown delete target {rest[0]!r}; expected 'word' or 'cat'")
        return True

    raise LexError(f"Unknown command {verb!r} (type 'help' for commands)")


def repl() -> None:
    print("zirkekpemim lex shell — type 'help' for commands, 'quit' to exit.")
    while True:
        try:
            line = input("lex> ").strip()
        except (EOFError, KeyboardInterrupt):
            print()
            break
        if not line or line.startswith("#"):
            continue
        try:
            tokens = shlex.split(line)
            keep_going = dispatch(tokens, interactive=True)
            if not keep_going:
                break
        except ValueError as err:
            print(f"Parse error: {err}")
        except LexError as err:
            print(f"Error: {err}")


def main() -> None:
    if len(sys.argv) == 1:
        repl()
        return
    try:
        dispatch(sys.argv[1:], interactive=False)
    except LexError as err:
        print(f"Error: {err}", file=sys.stderr)
        sys.exit(1)


if __name__ == "__main__":
    main()
