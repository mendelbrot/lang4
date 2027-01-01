#!/usr/bin/env python3
"""
Generate app/supabase/seed.sql (batched multi-row INSERTs with TRUNCATE before seed)
from the human-readable PSV and Markdown files in app/data/.
"""

from __future__ import annotations

import csv
import json
import re
import uuid
from pathlib import Path
from typing import Dict, List, Optional, Tuple

APP_ROOT = Path(__file__).resolve().parent.parent
DATA_DIR = APP_ROOT / "data"
WORDS_DIR = DATA_DIR / "words"
BRIDGE_DIR = DATA_DIR / "bridge-tables"
MD_DIR = DATA_DIR / "markdown"
OUT_PATH = APP_ROOT / "supabase" / "seed.sql"

NS = uuid.UUID("7f3c8c5e-2e3b-4c6e-9f44-2c2e0a5d8e11")

# Matches :word[label] or :word[label]{attrs}
WORD_DIRECTIVE_RE = re.compile(r":word\[([^\]]*)\](?:\{([^}]*)\})?")
KEY_ATTR_RE = re.compile(r'\bkey=(?:"([^"]+)"|\'([^\']+)\'|([^\s}]+))')


def stable_uuid(kind: str, key: str) -> str:
    return str(uuid.uuid5(NS, f"{kind}:{key}"))


def sql_str(val: Optional[str]) -> str:
    if val is None:
        return "NULL"
    return "'" + val.replace("'", "''") + "'"


def sql_text_array(items: List[str], cast: str = "text[]") -> str:
    if not items:
        return f"'{{}}'::{cast}"
    inner = ", ".join(sql_str(x) for x in items)
    return f"array[{inner}]::{cast}"


def emit_batch_insert(
    lines: List[str],
    table: str,
    columns: str,
    tuples: List[str],
    on_conflict: str = "",
) -> None:
    if not tuples:
        return
    suffix = f" {on_conflict}" if on_conflict else ""
    lines.append(f"insert into {table} ({columns}) values")
    for idx, tup in enumerate(tuples):
        sep = "," if idx < len(tuples) - 1 else f"{suffix};"
        lines.append(f"  {tup}{sep}")
    lines.append("")


def load_psv(path: Path) -> List[Dict[str, str]]:
    if not path.exists():
        return []
    with path.open("r", encoding="utf-8", newline="") as f:
        reader = csv.DictReader(f, delimiter="|")
        rows: List[Dict[str, str]] = []
        for row in reader:
            cleaned = {k.strip(): (v or "").strip() for k, v in row.items() if k is not None}
            if any(cleaned.values()):
                rows.append(cleaned)
        return rows


def load_optional_md(path: Path) -> str:
    if not path.exists():
        return ""
    return path.read_text(encoding="utf-8").strip()


def resolve_md_directives(md_text: str, word_id_by_key: Dict[str, str]) -> str:
    if not md_text:
        return ""

    def repl(match: re.Match[str]) -> str:
        label = match.group(1)
        attrs = (match.group(2) or "").strip()

        # Already resolved with id="..."
        if re.search(r"\bid=", attrs):
            return match.group(0)

        key_match = KEY_ATTR_RE.search(attrs)
        if key_match:
            wkey = (key_match.group(1) or key_match.group(2) or key_match.group(3) or "").strip()
            rest = KEY_ATTR_RE.sub("", attrs).strip()
        else:
            wkey = label.strip()
            rest = attrs

        wid = word_id_by_key.get(wkey) or word_id_by_key.get(wkey.lower())
        if not wid:
            return match.group(0)

        new_attrs = f'id="{wid}"' + (f" {rest}" if rest else "")
        return f":word[{label}]{{{new_attrs}}}"

    return WORD_DIRECTIVE_RE.sub(repl, md_text)


def parse_formula(formula: str, word_id_by_key: Dict[str, str]) -> List[Dict[str, str]]:
    tokens: List[Dict[str, str]] = []
    for tok in formula.split():
        if tok == "$D":
            tokens.append({"type": "special", "value": "dash"})
        elif tok == "$S":
            tokens.append({"type": "special", "value": "space"})
        elif tok == "$N":
            tokens.append({"type": "special", "value": "newline"})
        else:
            wid = word_id_by_key.get(tok) or word_id_by_key.get(tok.lower())
            if wid:
                tokens.append({"type": "word", "word_id": wid})
            else:
                tokens.append({"type": "literal", "text": tok})
    return tokens


def main() -> None:
    lines: List[str] = [
        "-- Auto-generated seed from app/data/ (batched multi-row INSERTs)",
        "-- Re-generate with: python3 app/scripts/generate_seed.py",
        "",
        "begin;",
        "",
        "-- Clear existing data cleanly before re-seeding",
        "truncate table",
        "  public.word_sound_features,",
        "  public.phoneme_sound_features,",
        "  public.sound_features,",
        "  public.example_groups,",
        "  public.word_examples,",
        "  public.examples,",
        "  public.word_relations,",
        "  public.relation_types,",
        "  public.word_groups,",
        "  public.groups,",
        "  public.words,",
        "  public.categories,",
        "  public.phonemes,",
        "  public.pages",
        "cascade;",
        "",
    ]

    # 1. Sound Features
    sf_rows = load_psv(DATA_DIR / "01-sound-features.psv")
    sf_ids: Dict[str, str] = {r["name"]: stable_uuid("sound_feature", r["name"]) for r in sf_rows}
    sf_tuples = [
        f"({sql_str(sf_ids[r['name']])}, {sql_str(r['name'])}, {sql_str(r['description'])}, "
        f"{sql_str(sf_ids[r['opposite']] if r['opposite'] else None)})"
        for r in sf_rows
    ]
    emit_batch_insert(
        lines,
        "public.sound_features",
        "id, name, description, opposite_feature_id",
        sf_tuples,
    )

    # 2. Phonemes & Phoneme Sound Features
    ph_rows = load_psv(DATA_DIR / "02-phonemes.psv")
    phoneme_ids: Dict[Tuple[str, str], str] = {
        (r["position"], r["character"]): stable_uuid("phoneme", f"{r['position']}:{r['character']}")
        for r in ph_rows
    }
    phoneme_tuples: List[str] = []
    psf_tuples: List[str] = []
    for row in ph_rows:
        pos = row["position"]
        ch = row["character"]
        pid = phoneme_ids[(pos, ch)]
        segs = [s.strip() for s in row["stroke_segments"].split("-") if s.strip()]
        comp_id = phoneme_ids[(pos, row["complement"])]
        phoneme_tuples.append(
            f"({sql_str(pid)}, {sql_str(pos)}::public.enum_phoneme_position, {sql_str(ch)}, "
            f"{sql_text_array(segs, 'text[]')}, {sql_str(comp_id)})"
        )
        for feat in [f.strip() for f in row["sound_features"].split(",") if f.strip()]:
            if feat in sf_ids:
                psf_tuples.append(f"({sql_str(pid)}, {sql_str(sf_ids[feat])})")

    emit_batch_insert(
        lines,
        "public.phonemes",
        "id, position, character, stroke_segments, complement_phoneme_id",
        phoneme_tuples,
    )
    emit_batch_insert(
        lines,
        "public.phoneme_sound_features",
        "phoneme_id, sound_feature_id",
        psf_tuples,
    )

    # Pre-scan words across app/data/words/*.psv so word IDs are available for markdown & derivations
    word_entries: List[Tuple[str, Dict[str, str]]] = []
    word_id_by_key: Dict[str, str] = {}
    for wpath in sorted(WORDS_DIR.glob("*.psv")):
        for row in load_psv(wpath):
            spelling = row["spelling"].strip().lower()
            wkey = (row["key"].strip() or spelling)
            if not wkey:
                raise ValueError(f"Word row in {wpath.name} missing both key and spelling: {row}")
            if wkey in word_id_by_key:
                raise ValueError(f"Duplicate word key '{wkey}' in {wpath.name}")
            word_id_by_key[wkey] = stable_uuid("word", wkey)
            word_entries.append((wkey, row))

    # 3. Categories
    cat_rows = load_psv(DATA_DIR / "03-categories.psv")
    cat_id_by_slug: Dict[str, str] = {r["slug"]: stable_uuid("category", r["slug"]) for r in cat_rows}
    cat_tuples: List[str] = []
    per_type_order: Dict[str, int] = {}
    for row in cat_rows:
        slug = row["slug"]
        cid = cat_id_by_slug[slug]
        cat_type = row["type"]
        per_type_order[cat_type] = per_type_order.get(cat_type, 0) + 1
        exp = resolve_md_directives(
            load_optional_md(MD_DIR / "categories" / f"{slug}.md"),
            word_id_by_key,
        )
        cat_tuples.append(
            f"({sql_str(cid)}, {sql_str(slug)}, {sql_str(row['name'])}, "
            f"{sql_str(cat_type)}::public.enum_category_type, "
            f"{sql_str(row['shape'])}::public.enum_syllable_shape, "
            f"{per_type_order[cat_type]}, {sql_str(row['description'])}, {sql_str(exp)})"
        )
    emit_batch_insert(
        lines,
        "public.categories",
        "id, slug, name, type, shape, sort_order, description, expanded_md",
        cat_tuples,
    )

    # 4. Words & Word Sound Features
    word_tuples: List[str] = []
    wsf_tuples: List[str] = []
    per_cat_order: Dict[str, int] = {}
    for wkey, row in word_entries:
        wid = word_id_by_key[wkey]
        cat_slug = row["category"]
        if cat_slug not in cat_id_by_slug:
            raise ValueError(f"Word '{wkey}' references unknown category '{cat_slug}'")
        cid = cat_id_by_slug[cat_slug]
        per_cat_order[cid] = per_cat_order.get(cid, 0) + 1

        spelling = row["spelling"].strip().lower() or None
        defs = [d.strip() for d in row["definitions"].split(";") if d.strip()]
        origins = row["origins"]
        exp = resolve_md_directives(
            load_optional_md(MD_DIR / "words" / f"{wkey}.md"),
            word_id_by_key,
        )

        deriv_raw = row["derivation"].strip()
        if deriv_raw:
            deriv_tokens = parse_formula(deriv_raw, word_id_by_key)
            deriv_sql = f"{sql_str(json.dumps(deriv_tokens, separators=(',', ':')))}::jsonb"
        else:
            deriv_sql = "NULL"

        word_tuples.append(
            f"({sql_str(wid)}, {sql_str(cid)}, {sql_str(spelling)}, "
            f"{sql_text_array(defs, 'text[]')}, {sql_str(exp)}, {sql_str(origins)}, "
            f"{deriv_sql}, {per_cat_order[cid]})"
        )
        for feat in [f.strip() for f in row["sound_features"].split(",") if f.strip()]:
            if feat in sf_ids:
                wsf_tuples.append(f"({sql_str(wid)}, {sql_str(sf_ids[feat])})")

    emit_batch_insert(
        lines,
        "public.words",
        "id, category_id, spelling, definition, expanded_md, origins, derivation, sort_order",
        word_tuples,
    )
    emit_batch_insert(
        lines,
        "public.word_sound_features",
        "word_id, sound_feature_id",
        wsf_tuples,
    )

    # 5. Groups
    group_rows = load_psv(DATA_DIR / "04-groups.psv")
    group_id_by_slug: Dict[str, str] = {r["slug"]: stable_uuid("group", r["slug"]) for r in group_rows}
    group_tuples: List[str] = []
    per_cat_group_order: Dict[str, int] = {}
    for row in group_rows:
        slug = row["slug"]
        gid = group_id_by_slug[slug]
        cid = cat_id_by_slug[row["category"]]
        per_cat_group_order[cid] = per_cat_group_order.get(cid, 0) + 1
        exp = resolve_md_directives(
            load_optional_md(MD_DIR / "groups" / f"{slug}.md"),
            word_id_by_key,
        )
        group_tuples.append(
            f"({sql_str(gid)}, {sql_str(cid)}, {sql_str(slug)}, {sql_str(row['name'])}, "
            f"{sql_str(row['description'])}, {sql_str(exp)}, {per_cat_group_order[cid]})"
        )
    emit_batch_insert(
        lines,
        "public.groups",
        "id, category_id, slug, name, description, expanded_md, sort_order",
        group_tuples,
    )

    # 6. Word Groups (bridge)
    wg_tuples: List[str] = []
    for row in load_psv(BRIDGE_DIR / "word-groups.psv"):
        wkey, gslug = row["word"], row["group"]
        if wkey not in word_id_by_key:
            print(f"Warning: word-groups.psv unknown word '{wkey}'", flush=True)
            continue
        if gslug not in group_id_by_slug:
            print(f"Warning: word-groups.psv unknown group '{gslug}'", flush=True)
            continue
        wg_tuples.append(f"({sql_str(word_id_by_key[wkey])}, {sql_str(group_id_by_slug[gslug])})")
    emit_batch_insert(
        lines,
        "public.word_groups",
        "word_id, group_id",
        wg_tuples,
        on_conflict="on conflict do nothing",
    )

    # 7. Relation Types
    rt_rows = load_psv(DATA_DIR / "05-relation-types.psv")
    rt_id_by_slug: Dict[str, str] = {r["slug"]: stable_uuid("relation_type", r["slug"]) for r in rt_rows}
    rt_tuples = [
        f"({sql_str(rt_id_by_slug[r['slug']])}, {sql_str(r['slug'])}, {sql_str(r['name'])}, "
        f"{sql_str(r['forward_label'])}, {sql_str(r['reverse_label'])}, "
        f"{r['is_symmetric'].lower()}, {r['is_one_to_one'].lower()}, "
        f"{sql_str(r['spelling_rule'])}::public.enum_spelling_rule, {sql_str(r['description'])})"
        for r in rt_rows
    ]
    emit_batch_insert(
        lines,
        "public.relation_types",
        "id, slug, name, forward_label, reverse_label, is_symmetric, is_one_to_one, spelling_rule, description",
        rt_tuples,
    )

    # 8. Word Relations (bridge)
    rel_tuples: List[str] = []
    for row in load_psv(BRIDGE_DIR / "word-relations.psv"):
        src, rt_slug, tgt = row["source"], row["relation_type"], row["target"]
        if src not in word_id_by_key or tgt not in word_id_by_key or rt_slug not in rt_id_by_slug:
            print(f"Warning: word-relations.psv unresolved row {row}", flush=True)
            continue
        rid = stable_uuid("word_relation", f"{src}:{tgt}:{rt_slug}")
        rel_tuples.append(
            f"({sql_str(rid)}, {sql_str(word_id_by_key[src])}, "
            f"{sql_str(word_id_by_key[tgt])}, {sql_str(rt_id_by_slug[rt_slug])})"
        )
    emit_batch_insert(
        lines,
        "public.word_relations",
        "id, source_word_id, target_word_id, relation_type_id",
        rel_tuples,
        on_conflict="on conflict do nothing",
    )

    # 9. Examples
    ex_rows = load_psv(DATA_DIR / "06-examples.psv")
    ex_id_by_key: Dict[str, str] = {r["key"]: stable_uuid("example", r["key"]) for r in ex_rows}
    ex_tuples: List[str] = []
    for idx, row in enumerate(ex_rows, start=1):
        ekey = row["key"]
        eid = ex_id_by_key[ekey]
        tokens = parse_formula(row["formula"], word_id_by_key) if row["formula"] else []
        tokens_json = json.dumps(tokens, separators=(",", ":"))
        ex_tuples.append(
            f"({sql_str(eid)}, {sql_str(tokens_json)}::jsonb, {sql_str(row['english'])}, "
            f"{sql_str(row['tokipona'])}, {sql_str(row['ithkuil'])}, {idx})"
        )
    emit_batch_insert(
        lines,
        "public.examples",
        "id, formula_tokens, english, tokipona, ithkuil, sort_order",
        ex_tuples,
    )

    # 10. Example Groups (bridge)
    eg_tuples: List[str] = []
    for row in load_psv(BRIDGE_DIR / "example-groups.psv"):
        ekey, gslug = row["example"], row["group"]
        if ekey not in ex_id_by_key or gslug not in group_id_by_slug:
            print(f"Warning: example-groups.psv unresolved row {row}", flush=True)
            continue
        eg_tuples.append(f"({sql_str(ex_id_by_key[ekey])}, {sql_str(group_id_by_slug[gslug])})")
    emit_batch_insert(
        lines,
        "public.example_groups",
        "example_id, group_id",
        eg_tuples,
        on_conflict="on conflict do nothing",
    )

    # 11. Word Examples (bridge — explicit, no auto-linking)
    we_tuples: List[str] = []
    for idx, row in enumerate(load_psv(BRIDGE_DIR / "word-examples.psv"), start=1):
        ekey, wkey, hl = row["example"], row["word"], row["highlight"]
        if ekey not in ex_id_by_key or wkey not in word_id_by_key:
            print(f"Warning: word-examples.psv unresolved row {row}", flush=True)
            continue
        weid = stable_uuid("word_example", f"{wkey}:{ekey}:{hl}:{idx}")
        we_tuples.append(
            f"({sql_str(weid)}, {sql_str(word_id_by_key[wkey])}, {sql_str(ex_id_by_key[ekey])}, {sql_str(hl)})"
        )
    emit_batch_insert(
        lines,
        "public.word_examples",
        "id, word_id, example_id, highlight",
        we_tuples,
        on_conflict="on conflict do nothing",
    )

    # 12. Pages
    page_rows = load_psv(DATA_DIR / "07-pages.psv")
    page_tuples: List[str] = []
    for idx, row in enumerate(page_rows, start=1):
        slug = row["slug"]
        pid = stable_uuid("page", slug)
        body = resolve_md_directives(
            load_optional_md(MD_DIR / "pages" / f"{slug}.md"),
            word_id_by_key,
        )
        page_tuples.append(
            f"({sql_str(pid)}, {sql_str(slug)}, {sql_str(row['title'])}, {sql_str(body)}, {idx})"
        )
    emit_batch_insert(
        lines,
        "public.pages",
        "id, slug, title, body_md, sort_order",
        page_tuples,
    )

    lines.append("commit;")
    lines.append("")

    OUT_PATH.write_text("\n".join(lines), encoding="utf-8")
    print(
        f"Wrote {OUT_PATH} from app/data/ "
        f"({len(sf_tuples)} sound_features, {len(phoneme_tuples)} phonemes, "
        f"{len(cat_tuples)} categories, {len(word_tuples)} words, "
        f"{len(group_tuples)} groups, {len(wg_tuples)} word_groups, "
        f"{len(rel_tuples)} relations, {len(ex_tuples)} examples, "
        f"{len(eg_tuples)} example_groups, {len(we_tuples)} word_examples, "
        f"{len(page_tuples)} pages)."
    )


if __name__ == "__main__":
    main()
