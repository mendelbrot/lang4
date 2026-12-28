#!/usr/bin/env python3
"""
Generate app/supabase/seed.sql from the legacy data/*.psv and data/site-content/**/*.md
files, plus starter relation_types, sample groups, x_transform words, and word_relations
for testing the React app locally.
"""

from __future__ import annotations

import csv
import json
import re
import uuid
from pathlib import Path
from typing import Dict, List, Optional, Tuple

REPO_ROOT = Path(__file__).resolve().parent.parent.parent
DATA_DIR = REPO_ROOT / "data"
CONTENT_DIR = DATA_DIR / "site-content"
OUT_PATH = REPO_ROOT / "app" / "supabase" / "seed.sql"

NS = uuid.UUID("7f3c8c5e-2e3b-4c6e-9f44-2c2e0a5d8e11")

VALID_SOUND_FEATURES = {
    "soft",
    "sharp",
    "high",
    "low",
    "flow",
}

SOUND_FEATURE_DEFS = [
    ("soft", "rounded, smooth, gentle, yielding", "sharp"),
    ("sharp", "pointy, angular, crisp, forceful", "soft"),
    ("high", "high, small, bright, light, quick", "low"),
    ("low", "low, big, heavy, dark, grounded", "high"),
    ("flow", "flowing, airy, liquid, continuous motion", None),
]

POS_MAP = {0: "onset", 1: "vowel", 2: "coda"}

VOWEL_COMPLEMENTS = {"i": "u", "u": "i", "e": "o", "o": "e", "a": "a"}
CONS_COMPLEMENTS = {
    "p": "b",
    "b": "p",
    "t": "d",
    "d": "t",
    "k": "g",
    "g": "k",
    "f": "v",
    "v": "f",
    "c": "j",
    "j": "c",
    "s": "z",
    "z": "s",
    "r": "l",
    "l": "r",
    "m": "n",
    "n": "m",
    "h": "h",
    "w": "w",
    "y": "y",
    "x": "x",
}

PHONEME_FEATURES: Dict[str, List[str]] = {
    "p": ["sharp"],
    "b": ["soft", "low"],
    "f": ["sharp", "flow"],
    "v": ["soft", "flow"],
    "t": ["sharp", "high"],
    "d": ["low"],
    "s": ["sharp", "flow", "high"],
    "z": ["flow"],
    "c": ["sharp", "high"],
    "j": ["high"],
    "x": [],
    "y": ["soft", "high"],
    "k": ["sharp"],
    "g": ["low"],
    "h": ["flow"],
    "r": ["flow"],
    "w": ["soft", "flow", "low"],
    "n": ["soft"],
    "m": ["soft", "low"],
    "l": ["soft", "flow"],
    "i": ["high"],
    "e": ["high"],
    "a": ["low"],
    "o": ["low"],
    "u": ["low"],
}

SP_MACRO_RE = re.compile(r'\{\{\s*sp\(["\']([^"\']+)["\']\)\s*\}\}')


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


def load_psv(path: Path) -> List[Dict[str, str]]:
    with path.open("r", encoding="utf-8", newline="") as f:
        reader = csv.DictReader(f, delimiter="|")
        return [
            {k.strip(): (v or "").strip() for k, v in row.items() if k is not None}
            for row in reader
        ]


def parse_frontmatter(text: str) -> Tuple[Dict[str, str], str]:
    lines = text.splitlines()
    if not lines or lines[0].strip() != "---":
        return {}, text
    meta: Dict[str, str] = {}
    end_idx = None
    for i in range(1, len(lines)):
        if lines[i].strip() == "---":
            end_idx = i
            break
        if ":" in lines[i]:
            k, v = lines[i].split(":", 1)
            meta[k.strip()] = v.strip()
    if end_idx is None:
        return {}, text
    body = "\n".join(lines[end_idx + 1 :]).lstrip("\n")
    return meta, body


def load_md_defs(dirpath: Path) -> Dict[str, str]:
    out: Dict[str, str] = {}
    if not dirpath.exists():
        return out
    for p in sorted(dirpath.glob("*.md")):
        meta, body = parse_frontmatter(p.read_text(encoding="utf-8"))
        item_id = meta.get("id") or p.stem.split("-", 1)[0]
        out[item_id] = body.strip()
    return out


def slugify(text: str) -> str:
    return re.sub(r"[^a-z0-9]+", "-", text.lower()).strip("-")


def convert_md_macros(
    md_text: str, word_id_map: Dict[str, str], word_label_map: Dict[str, str]
) -> str:
    def repl(match: re.Match[str]) -> str:
        raw_ref = match.group(1).strip()
        base_id = raw_ref.lstrip("*")
        target_uuid = word_id_map.get(base_id)
        if not target_uuid:
            return match.group(0)
        label = word_label_map.get(base_id, base_id)
        return f':word[{label}]{{id="{target_uuid}"}}'

    return SP_MACRO_RE.sub(repl, md_text)


def build_definition_array(short: str, definition: str) -> List[str]:
    parts: List[str] = []
    if short:
        parts.append(short)
    if definition:
        for item in definition.split(","):
            cleaned = item.strip()
            if cleaned and cleaned.lower() not in {p.lower() for p in parts}:
                parts.append(cleaned)
    return parts


def parse_sound_tags(tag_str: str) -> List[str]:
    if not tag_str:
        return []
    out: List[str] = []
    for raw in re.split(r"[,;\s]+", tag_str):
        t = raw.strip().lower()
        if t == "breath":
            t = "flow"
        if t in VALID_SOUND_FEATURES and t not in out:
            out.append(t)
    return out


def main() -> None:
    lines: List[str] = [
        "-- Auto-generated starter seed from data/*.psv and data/site-content/**/*.md",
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

    # 0. Sound Features
    sf_ids: Dict[str, str] = {
        name: stable_uuid("sound_feature", name) for name, _, _ in SOUND_FEATURE_DEFS
    }
    lines.append("-- Sound Features")
    for name, desc, opp_name in SOUND_FEATURE_DEFS:
        sfid = sf_ids[name]
        opp_id = sf_ids[opp_name] if opp_name else None
        lines.append(
            "insert into public.sound_features (id, name, description, opposite_feature_id) values "
            f"({sql_str(sfid)}, {sql_str(name)}, {sql_str(desc)}, {sql_str(opp_id)});"
        )
    lines.append("")

    # 1. Phonemes (from 00-display.psv)
    display_rows = load_psv(DATA_DIR / "00-display.psv")
    phoneme_ids: Dict[Tuple[str, str], str] = {}
    for row in display_rows:
        pos = POS_MAP[int(row["position"])]
        ch = row["character"]
        phoneme_ids[(pos, ch)] = stable_uuid("phoneme", f"{pos}:{ch}")

    lines.append("-- Phonemes")
    for row in display_rows:
        pos = POS_MAP[int(row["position"])]
        ch = row["character"]
        pid = phoneme_ids[(pos, ch)]
        segs = [s.strip() for s in row["lines"].split("-") if s.strip()]
        comp_ch = VOWEL_COMPLEMENTS[ch] if pos == "vowel" else CONS_COMPLEMENTS[ch]
        comp_id = phoneme_ids[(pos, comp_ch)]
        lines.append(
            "insert into public.phonemes (id, position, character, stroke_segments, complement_phoneme_id) values "
            f"({sql_str(pid)}, {sql_str(pos)}::public.enum_phoneme_position, {sql_str(ch)}, "
            f"{sql_text_array(segs, 'text[]')}, {sql_str(comp_id)});"
        )
        for feat in PHONEME_FEATURES.get(ch, []):
            lines.append(
                "insert into public.phoneme_sound_features (phoneme_id, sound_feature_id) values "
                f"({sql_str(pid)}, {sql_str(sf_ids[feat])});"
            )
    lines.append("")

    # 2. Categories (from 01-categories.psv) + Words (from 02-grammar.psv & 03-roots.psv)
    cat_rows = load_psv(DATA_DIR / "01-categories.psv")
    gram_rows = load_psv(DATA_DIR / "02-grammar.psv")
    root_rows = load_psv(DATA_DIR / "03-roots.psv")

    cat_id_map: Dict[str, str] = {r["id"]: stable_uuid("category", r["id"]) for r in cat_rows}
    all_word_rows = gram_rows + root_rows
    word_id_map: Dict[str, str] = {r["id"]: stable_uuid("word", r["id"]) for r in all_word_rows}
    word_label_map: Dict[str, str] = {
        r["id"]: (r.get("short") or r.get("spelling") or r["id"]) for r in all_word_rows
    }
    word_by_legacy: Dict[str, Dict[str, str]] = {r["id"]: r for r in all_word_rows}

    cat_md = load_md_defs(CONTENT_DIR / "definitions" / "categories")
    word_md = load_md_defs(CONTENT_DIR / "definitions" / "words")

    lines.append("-- Categories")
    per_type_order: Dict[str, int] = {}
    for row in cat_rows:
        cid = cat_id_map[row["id"]]
        slug = slugify(row["name"])
        cat_type = "function" if row.get("type", "").strip().lower() == "grammar" else "content"
        per_type_order[cat_type] = per_type_order.get(cat_type, 0) + 1
        desc = row.get("notes", "").strip()
        exp_raw = cat_md.get(row["id"], "")
        exp = convert_md_macros(exp_raw, word_id_map, word_label_map)
        lines.append(
            "insert into public.categories (id, slug, name, type, shape, sort_order, description, expanded_md) values "
            f"({sql_str(cid)}, {sql_str(slug)}, {sql_str(row['name'])}, "
            f"{sql_str(cat_type)}::public.enum_category_type, "
            f"{sql_str(row['shape'])}::public.enum_syllable_shape, {per_type_order[cat_type]}, {sql_str(desc)}, {sql_str(exp)});"
        )
    lines.append("")

    lines.append("-- Words (grammar + roots)")
    per_cat_order: Dict[str, int] = {}
    for row in all_word_rows:
        wid = word_id_map[row["id"]]
        cid = cat_id_map[row["category"]]
        per_cat_order[cid] = per_cat_order.get(cid, 0) + 1
        spelling = row["spelling"] or None
        defs = build_definition_array(row.get("short", ""), row.get("definition", ""))
        exp_raw = word_md.get(row["id"], "")
        exp = convert_md_macros(exp_raw, word_id_map, word_label_map)
        origins = row.get("notes", "")
        sound_tags = parse_sound_tags(row.get("tags", ""))
        lines.append(
            "insert into public.words (id, category_id, spelling, definition, expanded_md, origins, derivation, sort_order) values "
            f"({sql_str(wid)}, {sql_str(cid)}, {sql_str(spelling)}, "
            f"{sql_text_array(defs, 'text[]')}, {sql_str(exp)}, {sql_str(origins)}, NULL, "
            f"{per_cat_order[cid]});"
        )
        for feat in sound_tags:
            lines.append(
                "insert into public.word_sound_features (word_id, sound_feature_id) values "
                f"({sql_str(wid)}, {sql_str(sf_ids[feat])});"
            )

    # Starter x-transformed words (CV -> CVx, VN -> xVN) stored as CVN words in `form` (c2.08)
    x_samples = [
        ("g01.01", "xes", ["agency", "volitional actor concept"]),
        ("g01.02", "xom", ["patienthood", "undergoer concept"]),
        ("g03.01", "gux", ["the past", "bygone time"]),
        ("g03.03", "yex", ["the future", "time ahead"]),
        ("g10.01", "lax", ["abundance", "high degree concept"]),
        ("g10.03", "tix", ["scarcity", "low degree concept"]),
        ("g10.07", "six", ["opposition", "inverse concept"]),
    ]
    form_cid = cat_id_map["c2.08"]
    x_word_ids: Dict[str, str] = {}
    lines.append("")
    lines.append("-- Starter x-transformed words")
    for base_legacy, x_spelling, x_defs in x_samples:
        x_wid = stable_uuid("word", f"x:{base_legacy}")
        x_word_ids[base_legacy] = x_wid
        per_cat_order[form_cid] = per_cat_order.get(form_cid, 0) + 1
        lines.append(
            "insert into public.words (id, category_id, spelling, definition, expanded_md, origins, derivation, sort_order) values "
            f"({sql_str(x_wid)}, {sql_str(form_cid)}, {sql_str(x_spelling)}, "
            f"{sql_text_array(x_defs, 'text[]')}, '', 'x-transform of {word_by_legacy[base_legacy]['spelling']}', NULL, "
            f"{per_cat_order[form_cid]});"
        )
    lines.append("")

    # 3. Relation Types
    rel_types = [
        ("taxonomical", "Taxonomical", "is a type of", "has subtype", False, False, "none", "Subtype-to-supertype hierarchy"),
        ("part_whole", "Part / Whole", "is part of", "contains", False, False, "none", "Meronym-to-holonym composition"),
        ("x_transform", "X-Transform", "x-derives to", "x-derived from", False, True, "x_transform", "Grammar morpheme to x-derived CVN root"),
        ("complement", "Complement", "complements", "complements", True, True, "complement", "Complementary yin/yang pair"),
    ]
    rt_id_map: Dict[str, str] = {}
    lines.append("-- Relation Types")
    for slug, name, fwd, rev, sym, oto, rule, desc in rel_types:
        rtid = stable_uuid("relation_type", slug)
        rt_id_map[slug] = rtid
        lines.append(
            "insert into public.relation_types (id, slug, name, forward_label, reverse_label, is_symmetric, is_one_to_one, spelling_rule, description) values "
            f"({sql_str(rtid)}, {sql_str(slug)}, {sql_str(name)}, {sql_str(fwd)}, {sql_str(rev)}, "
            f"{str(sym).lower()}, {str(oto).lower()}, {sql_str(rule)}::public.enum_spelling_rule, {sql_str(desc)});"
        )
    lines.append("")

    # 4. Starter Groups & Word Groups (including a couple of cross-category memberships)
    starter_groups = [
        ("c1.01", "core-arguments", "core arguments", "Fluid-S core clause roles.", ["g01.01", "g01.02", "g01.03", "g01.04", "g01.05", "g01.06"]),
        ("c1.01", "space-and-time", "space & time", "Spatiotemporal cases and anchors.", ["g01.07", "g01.08", "g01.09", "g01.10", "g01.11", "r08.02"]),
        ("c1.01", "reason-quartet", "reason quartet", "Causal, purposive, conditional, and concessive linkers.", ["g01.17", "g01.18", "g01.19", "g01.20"]),
        ("c2.02", "plants", "plants", "Flora and edible plant parts.", ["r02.02", "r02.03", "r02.04", "r02.05", "r02.06", "r02.07", "r01.11"]),
        ("c2.02", "animals", "animals", "Living fauna across habitats.", ["r02.09", "r02.10", "r02.11", "r02.12", "r02.13"]),
        ("c2.02", "body-parts", "body parts", "Anatomy and organs.", ["r02.14", "r02.15", "r02.16", "r02.17", "r02.18", "r02.19", "r02.20"]),
        ("c2.03", "locomotion", "locomotion", "Ways of moving through space.", ["r03.01", "r03.14", "r03.15", "r03.16", "r03.17", "r03.18"]),
        ("c2.03", "forces", "forces", "Push, pull, attraction, and expansion.", ["r03.22", "r03.23", "r03.24", "r03.25", "r03.26", "r03.27"]),
        ("c2.05", "colors", "colors", "Chromatic hues and shades.", ["r05.04", "r05.05", "r05.06", "r05.07", "r05.08", "r05.09", "r05.10", "r05.11", "r05.12", "r05.13", "r05.14"]),
        ("c2.05", "perception", "perception", "Senses and sensory verbs.", ["r05.01", "r05.02", "r05.03", "r05.15", "r05.23"]),
    ]
    lines.append("-- Starter Groups")
    for idx, (cat_legacy, slug, name, desc, member_ids) in enumerate(starter_groups, start=1):
        gid = stable_uuid("group", slug)
        cid = cat_id_map[cat_legacy]
        lines.append(
            "insert into public.groups (id, category_id, slug, name, description, expanded_md, sort_order) values "
            f"({sql_str(gid)}, {sql_str(cid)}, {sql_str(slug)}, {sql_str(name)}, {sql_str(desc)}, '', {idx});"
        )
        for m_legacy in member_ids:
            if m_legacy in word_id_map:
                lines.append(
                    "insert into public.word_groups (word_id, group_id) values "
                    f"({sql_str(word_id_map[m_legacy])}, {sql_str(gid)});"
                )
    lines.append("")

    # 5. Starter Word Relations
    starter_relations = [
        # taxonomical (child -> parent)
        ("r02.03", "r02.02", "taxonomical"),  # tree -> plant
        ("r02.04", "r02.02", "taxonomical"),  # flower -> plant
        ("r02.05", "r02.02", "taxonomical"),  # bush -> plant
        ("r02.06", "r02.02", "taxonomical"),  # grass -> plant
        ("r05.05", "r05.04", "taxonomical"),  # white -> color
        ("r05.06", "r05.04", "taxonomical"),  # black -> color
        ("r05.09", "r05.04", "taxonomical"),  # red -> color
        ("r05.10", "r05.04", "taxonomical"),  # yellow -> color
        ("r05.11", "r05.04", "taxonomical"),  # blue -> color
        ("r03.14", "r03.01", "taxonomical"),  # crawl -> move
        ("r03.15", "r03.01", "taxonomical"),  # walk -> move
        ("r03.16", "r03.01", "taxonomical"),  # run -> move
        ("r03.17", "r03.01", "taxonomical"),  # fly swim -> move
        # part_whole (part -> whole)
        ("r02.14", "r02.01", "part_whole"),   # head -> body
        ("r02.15", "r02.01", "part_whole"),   # mouth -> body
        ("r02.16", "r02.01", "part_whole"),   # hand -> body
        ("r02.17", "r02.01", "part_whole"),   # foot -> body
        ("r02.18", "r02.01", "part_whole"),   # internal organ -> body
        ("r02.20", "r02.01", "part_whole"),   # skin -> body
        ("r02.07", "r02.02", "part_whole"),   # fruit -> plant
        # complement (symmetric 1-to-1)
        ("g01.08", "g01.09", "complement"),   # ablative <-> allative
        ("g01.14", "g01.15", "complement"),   # comitative <-> abessive
        ("g11.02", "g11.03", "complement"),   # inceptive <-> terminative
        ("r08.04", "r08.05", "complement"),   # front <-> back
        ("r08.07", "r08.08", "complement"),   # top <-> bottom
        ("r03.24", "r03.25", "complement"),   # push <-> pull
    ]
    lines.append("-- Starter Word Relations")
    for src_legacy, tgt_legacy, rt_slug in starter_relations:
        if src_legacy in word_id_map and tgt_legacy in word_id_map:
            rid = stable_uuid("word_relation", f"{src_legacy}:{tgt_legacy}:{rt_slug}")
            lines.append(
                "insert into public.word_relations (id, source_word_id, target_word_id, relation_type_id) values "
                f"({sql_str(rid)}, {sql_str(word_id_map[src_legacy])}, {sql_str(word_id_map[tgt_legacy])}, {sql_str(rt_id_map[rt_slug])});"
            )
    for base_legacy, x_wid in x_word_ids.items():
        rid = stable_uuid("word_relation", f"{base_legacy}:x:{base_legacy}:x_transform")
        lines.append(
            "insert into public.word_relations (id, source_word_id, target_word_id, relation_type_id) values "
            f"({sql_str(rid)}, {sql_str(word_id_map[base_legacy])}, {sql_str(x_wid)}, {sql_str(rt_id_map['x_transform'])});"
        )
    lines.append("")

    # 6. Examples & Word Examples (from 04-examples.psv & 05-word-example-connections.psv)
    ex_rows = load_psv(DATA_DIR / "04-examples.psv")
    conn_rows = load_psv(DATA_DIR / "05-word-example-connections.psv")
    ex_id_map: Dict[str, str] = {r["id"]: stable_uuid("example", r["id"]) for r in ex_rows}

    lines.append("-- Examples")
    for idx, row in enumerate(ex_rows, start=1):
        eid = ex_id_map[row["id"]]
        formula = row.get("formula", "").strip()
        tokens: List[Dict[str, str]] = []
        if formula:
            for chunk in formula.split():
                if chunk == "$N":
                    tokens.append({"type": "special", "value": "newline"})
                    continue
                for part in chunk.split("-"):
                    if not part:
                        continue
                    if part in ("$D", "PRD"):
                        tokens.append({"type": "special", "value": "dash"})
                    elif part == "$S":
                        tokens.append({"type": "special", "value": "space"})
                    elif part == "$N":
                        tokens.append({"type": "special", "value": "newline"})
                    else:
                        base_id = part.lstrip("*")
                        if base_id in word_id_map:
                            tokens.append({"type": "word", "word_id": word_id_map[base_id]})
                        else:
                            tokens.append({"type": "literal", "text": part})
        tokens_json = json.dumps(tokens, separators=(",", ":"))
        lines.append(
            "insert into public.examples (id, formula_tokens, english, tokipona, ithkuil, sort_order) values "
            f"({sql_str(eid)}, {sql_str(tokens_json)}::jsonb, {sql_str(row.get('english', ''))}, "
            f"{sql_str(row.get('tokipona', ''))}, {sql_str(row.get('ithkuil', ''))}, {idx});"
        )
    lines.append("")

    # Starter Example-Group memberships
    starter_ex_groups = [
        ("core-arguments", ["e0001", "e0002", "e0003", "e0004", "e0005"]),
        ("space-and-time", ["e0015", "e0016", "e0020", "e0028"]),
        ("reason-quartet", ["e0037", "e0040", "e0042", "e0044"]),
    ]
    lines.append("-- Starter Example-Group Memberships")
    for g_slug, ex_legacy_list in starter_ex_groups:
        gid = stable_uuid("group", g_slug)
        for ex_legacy in ex_legacy_list:
            if ex_legacy in ex_id_map:
                lines.append(
                    "insert into public.example_groups (example_id, group_id) values "
                    f"({sql_str(ex_id_map[ex_legacy])}, {sql_str(gid)}) on conflict do nothing;"
                )
    lines.append("")

    lines.append("-- Word-Example Connections")
    for idx, row in enumerate(conn_rows, start=1):
        w_legacy = row.get("word", "")
        e_legacy = row.get("example", "")
        hl = row.get("highlight", "")
        if w_legacy in word_id_map and e_legacy in ex_id_map:
            weid = stable_uuid("word_example", f"{w_legacy}:{e_legacy}:{hl}:{idx}")
            lines.append(
                "insert into public.word_examples (id, word_id, example_id, highlight) values "
                f"({sql_str(weid)}, {sql_str(word_id_map[w_legacy])}, {sql_str(ex_id_map[e_legacy])}, {sql_str(hl)}) "
                "on conflict do nothing;"
            )
    lines.append("")

    # 7. Pages (from data/site-content/pages/*.md)
    page_order = ["about.md", "structural-overview.md", "sounds-and-writing.md"]
    lines.append("-- Pages")
    pages_dir = CONTENT_DIR / "pages"
    for idx, fname in enumerate(page_order, start=1):
        p = pages_dir / fname
        if not p.exists():
            continue
        meta, body = parse_frontmatter(p.read_text(encoding="utf-8"))
        slug = meta.get("slug") or p.stem
        title = meta.get("title") or slug.replace("-", " ")
        pid = stable_uuid("page", slug)
        body_converted = convert_md_macros(body.strip(), word_id_map, word_label_map)
        lines.append(
            "insert into public.pages (id, slug, title, body_md, sort_order) values "
            f"({sql_str(pid)}, {sql_str(slug)}, {sql_str(title)}, {sql_str(body_converted)}, {idx});"
        )

    lines.append("")
    lines.append("commit;")
    lines.append("")

    OUT_PATH.write_text("\n".join(lines), encoding="utf-8")
    print(
        f"Wrote {OUT_PATH} ({len(display_rows)} phonemes, {len(cat_rows)} categories, "
        f"{len(all_word_rows) + len(x_samples)} words, {len(starter_groups)} groups, "
        f"{len(starter_relations) + len(x_samples)} relations, {len(ex_rows)} examples, "
        f"{len(conn_rows)} word_examples)."
    )


if __name__ == "__main__":
    main()
