#!/usr/bin/env python3
"""
Interactive CLI utility to choose spellings for each connected complement / x_transform
pair or quadrad in app/data/, cascading the chosen spelling to all other members and
atomically updating all references across app/data/.

Usage:
  python3 app/scripts/assign_quadrads.py               # walk through out-of-sync quadrads
  python3 app/scripts/assign_quadrads.py --all         # review all quadrads (even synced ones)
  python3 app/scripts/assign_quadrads.py --uncoined    # interactively assign uncoined words
  python3 app/scripts/assign_quadrads.py --auto-uncoined # randomly auto-assign all remaining uncoined words
  python3 app/scripts/assign_quadrads.py --check       # non-interactive status report
"""

from __future__ import annotations

import argparse
import csv
import random
import re
import sys
from collections import defaultdict, deque
from dataclasses import dataclass
from pathlib import Path
from typing import Dict, List, Optional, Set, Tuple

APP_ROOT = Path(__file__).resolve().parent.parent
DATA_DIR = APP_ROOT / "data"
WORDS_DIR = DATA_DIR / "words"
BRIDGE_DIR = DATA_DIR / "bridge-tables"
MD_DIR = DATA_DIR / "markdown"


@dataclass
class WordRec:
    key: str
    file_path: Path
    category: str
    spelling: str
    definitions: str
    origins: str
    derivation: str
    sound_features: List[str]

    @property
    def gloss(self) -> str:
        return self.definitions.split(";")[0].strip() if self.definitions else self.key


def load_psv(path: Path) -> Tuple[List[str], List[Dict[str, str]]]:
    with path.open("r", encoding="utf-8", newline="") as f:
        reader = csv.DictReader(f, delimiter="|")
        header = [h.strip() for h in (reader.fieldnames or [])]
        rows: List[Dict[str, str]] = []
        for row in reader:
            cleaned = {k.strip(): (v or "").strip() for k, v in row.items() if k is not None}
            if any(cleaned.values()):
                rows.append(cleaned)
        return header, rows


def write_psv(path: Path, header: List[str], rows: List[Dict[str, str]]) -> None:
    lines = ["|".join(header)]
    for r in rows:
        lines.append("|".join(r.get(col, "") for col in header))
    path.write_text("\n".join(lines) + "\n", encoding="utf-8")


class LexiconData:
    def __init__(self) -> None:
        self.sf_opposite: Dict[str, Optional[str]] = {}
        _, sf_rows = load_psv(DATA_DIR / "01-sound-features.psv")
        for r in sf_rows:
            self.sf_opposite[r["name"]] = r["opposite"] or None

        self.phoneme_comp: Dict[Tuple[str, str], str] = {}
        self.phoneme_feats: Dict[Tuple[str, str], List[str]] = {}
        self.onsets: List[str] = []
        self.vowels: Set[str] = set()
        self.vowel_list: List[str] = []
        self.codas: List[str] = []
        _, ph_rows = load_psv(DATA_DIR / "02-phonemes.psv")
        for r in ph_rows:
            pos, ch = r["position"], r["character"]
            self.phoneme_comp[(pos, ch)] = r["complement"]
            self.phoneme_feats[(pos, ch)] = [
                f.strip() for f in r["sound_features"].split(",") if f.strip()
            ]
            if pos == "onset" and ch != "x":
                self.onsets.append(ch)
            elif pos == "vowel":
                self.vowels.add(ch)
                self.vowel_list.append(ch)
            elif pos == "coda" and ch != "x":
                self.codas.append(ch)

        self.cat_shape: Dict[str, str] = {}
        _, cat_rows = load_psv(DATA_DIR / "03-categories.psv")
        for r in cat_rows:
            self.cat_shape[r["slug"]] = r["shape"]

        self.words: Dict[str, WordRec] = {}
        self.word_order: List[str] = []
        self.reload_words_and_relations()

    def reload_words_and_relations(self) -> None:
        self.words.clear()
        self.word_order.clear()
        for wpath in sorted(WORDS_DIR.glob("*.psv")):
            _, rows = load_psv(wpath)
            for r in rows:
                sp = r["spelling"].strip().lower()
                wkey = r["key"].strip() or sp
                rec = WordRec(
                    key=wkey,
                    file_path=wpath,
                    category=r["category"],
                    spelling=sp,
                    definitions=r["definitions"],
                    origins=r["origins"],
                    derivation=r["derivation"],
                    sound_features=[
                        f.strip() for f in r["sound_features"].split(",") if f.strip()
                    ],
                )
                self.words[wkey] = rec
                self.word_order.append(wkey)

        self.comp_map: Dict[str, str] = {}
        self.x_fwd: Dict[str, str] = {}
        self.x_rev: Dict[str, str] = {}
        _, rel_rows = load_psv(BRIDGE_DIR / "word-relations.psv")
        for r in rel_rows:
            src, rt, tgt = r["source"], r["relation_type"], r["target"]
            if src not in self.words or tgt not in self.words:
                continue
            if rt == "complement":
                self.comp_map[src] = tgt
                self.comp_map[tgt] = src
            elif rt == "x_transform":
                self.x_fwd[src] = tgt
                self.x_rev[tgt] = src

    def used_spellings(self, exclude_keys: Set[str]) -> Dict[str, str]:
        return {
            w.spelling: w.key
            for k, w in self.words.items()
            if w.spelling and k not in exclude_keys
        }

    def compute_complement(self, sp: str) -> Optional[str]:
        sp = sp.strip().lower()
        if not sp:
            return None
        pos_chars: List[Tuple[str, str]] = []
        if len(sp) == 3:
            pos_chars = [("onset", sp[0]), ("vowel", sp[1]), ("coda", sp[2])]
        elif len(sp) == 2:
            if sp[0] in self.vowels:
                pos_chars = [("vowel", sp[0]), ("coda", sp[1])]
            else:
                pos_chars = [("onset", sp[0]), ("vowel", sp[1])]
        elif len(sp) == 1 and sp[0] in self.vowels:
            pos_chars = [("vowel", sp[0])]
        else:
            return None

        out = []
        for pos, ch in pos_chars:
            comp = self.phoneme_comp.get((pos, ch))
            if not comp:
                return None
            out.append(comp)
        res = "".join(out)
        if res == sp:
            return None
        return res

    def self_complementing_letters(self, sp: str) -> List[str]:
        """Return self-complementing letters (e.g. a, h) present in sp (excluding x-transform marker)."""
        sp = sp.strip().lower()
        pos_chars: List[Tuple[str, str]] = []
        if len(sp) == 3:
            pos_chars = [("onset", sp[0]), ("vowel", sp[1]), ("coda", sp[2])]
        elif len(sp) == 2:
            pos_chars = [("vowel", sp[0]), ("coda", sp[1])] if sp[0] in self.vowels else [("onset", sp[0]), ("vowel", sp[1])]
        elif len(sp) == 1 and sp[0] in self.vowels:
            pos_chars = [("vowel", sp[0])]
        found: List[str] = []
        for pos, ch in pos_chars:
            if ch == "x":
                continue
            if self.phoneme_comp.get((pos, ch)) == ch and ch not in found:
                found.append(ch)
        return found

    def compute_x_fwd(self, sp: str) -> Optional[str]:
        sp = sp.strip().lower()
        if len(sp) != 2:
            return None
        v0, v1 = sp[0] in self.vowels, sp[1] in self.vowels
        if not v0 and v1:
            return f"{sp}x"
        if v0 and not v1:
            return f"x{sp}"
        return None

    def compute_x_rev(self, sp: str) -> Optional[str]:
        sp = sp.strip().lower()
        if len(sp) != 3:
            return None
        if sp.startswith("x") and sp[1] in self.vowels and sp[2] not in self.vowels:
            return sp[1:]
        if sp.endswith("x") and sp[0] not in self.vowels and sp[1] in self.vowels:
            return sp[:2]
        return None

    def get_quadrads(self) -> List[List[str]]:
        visited: Set[str] = set()
        quadrads: List[List[str]] = []

        for wkey in self.word_order:
            if wkey in visited:
                continue
            if wkey not in self.comp_map and wkey not in self.x_fwd and wkey not in self.x_rev:
                continue
            # BFS connected component
            comp: Set[str] = set()
            q = deque([wkey])
            while q:
                cur = q.popleft()
                if cur in comp:
                    continue
                comp.add(cur)
                for nxt in (self.comp_map.get(cur), self.x_fwd.get(cur), self.x_rev.get(cur)):
                    if nxt and nxt not in comp:
                        q.append(nxt)
            visited |= comp

            # Order canonically: [base, comp(base), x(base), comp(x(base)) or x(comp(base))]
            bases = [k for k in self.word_order if k in comp and k not in self.x_rev]
            anchor = bases[0] if bases else sorted(comp)[0]
            ordered = [anchor]
            c1 = self.comp_map.get(anchor)
            if c1 and c1 not in ordered:
                ordered.append(c1)
            x1 = self.x_fwd.get(anchor)
            if x1 and x1 not in ordered:
                ordered.append(x1)
            x2 = (self.comp_map.get(x1) if x1 else None) or (self.x_fwd.get(c1) if c1 else None)
            if x2 and x2 not in ordered:
                ordered.append(x2)
            for k in self.word_order:
                if k in comp and k not in ordered:
                    ordered.append(k)
            quadrads.append(ordered)
        return quadrads

    def cascade_from(self, members: List[str], anchor_key: str, anchor_spelling: str) -> Tuple[Optional[Dict[str, str]], Optional[str]]:
        """Cascade anchor_spelling across all members via complement & x_transform edges."""
        assigned: Dict[str, str] = {anchor_key: anchor_spelling.strip().lower()}
        member_set = set(members)
        q = deque([anchor_key])

        while q:
            cur = q.popleft()
            cur_sp = assigned[cur]

            # Check shape compatibility
            expected_shape = self.cat_shape.get(self.words[cur].category)
            if not self.matches_shape(cur_sp, expected_shape):
                return None, f"'{cur_sp}' doesn't match shape {expected_shape} for {cur}"

            neighbors: List[Tuple[Optional[str], Optional[str], str]] = [
                (self.comp_map.get(cur), self.compute_complement(cur_sp), "complement"),
                (self.x_fwd.get(cur), self.compute_x_fwd(cur_sp), "x_transform"),
                (self.x_rev.get(cur), self.compute_x_rev(cur_sp), "x_transform reverse"),
            ]
            for nxt, nxt_sp, kind in neighbors:
                if not nxt or nxt not in member_set:
                    continue
                if not nxt_sp:
                    return None, f"cannot compute {kind} of '{cur_sp}' (e.g. contains 'a' or wrong length)"
                if nxt in assigned:
                    if assigned[nxt] != nxt_sp:
                        return None, f"inconsistent cascade at {nxt}: '{assigned[nxt]}' vs '{nxt_sp}'"
                else:
                    assigned[nxt] = nxt_sp
                    q.append(nxt)

        if len(assigned) != len(members):
            return None, "disconnected members"
        if len(set(assigned.values())) != len(assigned):
            return None, "duplicate spelling within quadrad"
        return assigned, None

    def matches_shape(self, sp: str, shape: Optional[str]) -> bool:
        if not shape or not sp:
            return False
        if shape == "V":
            return len(sp) == 1 and sp[0] in self.vowels
        if shape == "CV":
            return len(sp) == 2 and sp[0] not in self.vowels and sp[1] in self.vowels
        if shape == "VN":
            return len(sp) == 2 and sp[0] in self.vowels and sp[1] not in self.vowels
        if shape == "CVN":
            return len(sp) == 3 and sp[0] not in self.vowels and sp[1] in self.vowels and sp[2] not in self.vowels
        return True

    def is_quadrad_synced(self, members: List[str]) -> bool:
        first = self.words[members[0]]
        if not first.spelling:
            return False
        cascaded, err = self.cascade_from(members, members[0], first.spelling)
        if err or not cascaded:
            return False
        return all(self.words[k].spelling == sp for k, sp in cascaded.items())

    def draw_weighted_candidates(self, members: List[str], count: int = 4) -> List[Dict[str, str]]:
        anchor = members[0]
        anchor_word = self.words[anchor]
        shape = self.cat_shape[anchor_word.category]
        outside_used = self.used_spellings(set(members))

        # Generate eligible pool (no 'a' if anchor has a complement)
        needs_comp = any(m in self.comp_map for m in members)
        vowels = [v for v in self.vowel_list if not (needs_comp and v == "a")]

        pool: List[str] = []
        if shape == "V":
            pool = list(vowels)
        elif shape == "CV":
            pool = [c + v for c in self.onsets for v in vowels]
        elif shape == "VN":
            pool = [v + n for v in vowels for n in self.codas]
        elif shape == "CVN":
            pool = [c + v + n for c in self.onsets for v in vowels for n in self.codas]

        # Score by anchor sound features
        wanted = set(anchor_word.sound_features)
        opposites = {
            self.sf_opposite[f] for f in wanted if self.sf_opposite.get(f) and self.sf_opposite[f] not in wanted
        }

        valid_cascades: List[Tuple[float, Dict[str, str]]] = []
        for cand in pool:
            cascaded, err = self.cascade_from(members, anchor, cand)
            if err or not cascaded:
                continue
            if any(sp in outside_used for sp in cascaded.values()):
                continue
            weight = 1.0
            if wanted:
                pos_chars: List[Tuple[str, str]] = []
                if len(cand) == 3:
                    pos_chars = [("onset", cand[0]), ("vowel", cand[1]), ("coda", cand[2])]
                elif len(cand) == 2:
                    pos_chars = [("vowel", cand[0]), ("coda", cand[1])] if cand[0] in self.vowels else [("onset", cand[0]), ("vowel", cand[1])]
                elif len(cand) == 1:
                    pos_chars = [("vowel", cand[0])]
                for pc in pos_chars:
                    pfeats = self.phoneme_feats.get(pc, [])
                    for pf in pfeats:
                        if pf in wanted:
                            weight *= 2.4
                        elif pf in opposites:
                            weight *= 0.45
            valid_cascades.append((weight, cascaded))

        picked: List[Dict[str, str]] = []
        remaining = list(valid_cascades)
        for _ in range(min(count, len(remaining))):
            total = sum(w for w, _ in remaining)
            r = random.random() * total
            acc = 0.0
            chosen_idx = 0
            for idx, (w, _) in enumerate(remaining):
                acc += w
                if acc >= r:
                    chosen_idx = idx
                    break
            _, item = remaining.pop(chosen_idx)
            picked.append(item)
        return picked

    def draw_weighted_single(self, word_key: str, count: int = 6) -> List[str]:
        """Draw up to `count` collision-free weighted spellings for a single uncoined word."""
        w = self.words[word_key]
        shape = self.cat_shape[w.category]
        outside_used = self.used_spellings({word_key})

        pool: List[str] = []
        if shape == "V":
            pool = list(self.vowel_list)
        elif shape == "CV":
            pool = [c + v for c in self.onsets for v in self.vowel_list]
        elif shape == "VN":
            pool = [v + n for v in self.vowel_list for n in self.codas]
        elif shape == "CVN":
            pool = [c + v + n for c in self.onsets for v in self.vowel_list for n in self.codas]

        wanted = set(w.sound_features)
        opposites = {
            self.sf_opposite[f] for f in wanted if self.sf_opposite.get(f) and self.sf_opposite[f] not in wanted
        }

        weighted: List[Tuple[float, str]] = []
        for cand in pool:
            if cand in outside_used:
                continue
            weight = 1.0
            if wanted:
                pos_chars: List[Tuple[str, str]] = []
                if len(cand) == 3:
                    pos_chars = [("onset", cand[0]), ("vowel", cand[1]), ("coda", cand[2])]
                elif len(cand) == 2:
                    pos_chars = (
                        [("vowel", cand[0]), ("coda", cand[1])]
                        if cand[0] in self.vowels
                        else [("onset", cand[0]), ("vowel", cand[1])]
                    )
                elif len(cand) == 1:
                    pos_chars = [("vowel", cand[0])]
                for pc in pos_chars:
                    for pf in self.phoneme_feats.get(pc, []):
                        if pf in wanted:
                            weight *= 2.4
                        elif pf in opposites:
                            weight *= 0.45
            weighted.append((weight, cand))

        picked: List[str] = []
        remaining = list(weighted)
        for _ in range(min(count, len(remaining))):
            total = sum(wt for wt, _ in remaining)
            r = random.random() * total
            acc = 0.0
            chosen_idx = 0
            for idx, (wt, _) in enumerate(remaining):
                acc += wt
                if acc >= r:
                    chosen_idx = idx
                    break
            _, item = remaining.pop(chosen_idx)
            picked.append(item)
        return picked

    def apply_rename_map(self, new_spellings: Dict[str, str]) -> None:
        """
        Atomically update spellings for the given word keys, and rename any changed word keys
        across words/*.psv, bridge-tables/*.psv, 06-examples.psv, and markdown/**/*.md.
        """
        # Build old_key -> new_key (for coined words, key == spelling)
        key_renames: Dict[str, str] = {}
        for old_key, new_sp in new_spellings.items():
            if old_key != new_sp:
                key_renames[old_key] = new_sp

        # Two-phase temp tokens so swaps (e.g. a->b, b->a) never collide
        to_tmp = {old_k: f"__TMP_QUAD_{i}__" for i, old_k in enumerate(key_renames)}
        from_tmp = {tmp: key_renames[old_k] for old_k, tmp in to_tmp.items()}

        def map_token_list(text: str) -> str:
            if not text.strip():
                return text
            toks = text.split()
            toks = [to_tmp.get(t, t) for t in toks]
            toks = [from_tmp.get(t, t) for t in toks]
            return " ".join(toks)

        def map_single(val: str) -> str:
            v = to_tmp.get(val, val)
            return from_tmp.get(v, v)

        # 1. Update words/*.psv
        for wpath in sorted(WORDS_DIR.glob("*.psv")):
            header, rows = load_psv(wpath)
            changed = False
            for r in rows:
                old_key = r["key"].strip() or r["spelling"].strip().lower()
                if old_key in new_spellings:
                    r["spelling"] = new_spellings[old_key]
                    r["key"] = ""
                    changed = True
                if r.get("derivation"):
                    new_deriv = map_token_list(r["derivation"])
                    if new_deriv != r["derivation"]:
                        r["derivation"] = new_deriv
                        changed = True
            if changed:
                write_psv(wpath, header, rows)

        if not key_renames:
            self.reload_words_and_relations()
            return

        # 2. Update bridge tables
        bridge_cols = {
            BRIDGE_DIR / "word-groups.psv": ["word"],
            BRIDGE_DIR / "word-relations.psv": ["source", "target"],
            BRIDGE_DIR / "word-examples.psv": ["word"],
        }
        for bpath, cols in bridge_cols.items():
            if not bpath.exists():
                continue
            header, rows = load_psv(bpath)
            changed = False
            for r in rows:
                for col in cols:
                    new_val = map_single(r[col])
                    if new_val != r[col]:
                        r[col] = new_val
                        changed = True
            if changed:
                write_psv(bpath, header, rows)

        # 3. Update 06-examples.psv formulas
        ex_path = DATA_DIR / "06-examples.psv"
        header, rows = load_psv(ex_path)
        ex_changed = False
        for r in rows:
            if r.get("formula"):
                new_f = map_token_list(r["formula"])
                if new_f != r["formula"]:
                    r["formula"] = new_f
                    ex_changed = True
        if ex_changed:
            write_psv(ex_path, header, rows)

        # 4. Update markdown directives (:word[...]{key="old"} and :word[old])
        key_attr_re = re.compile(r'(:word\[[^\]]*\]\{[^}]*\bkey=)(?:"([^"]+)"|\'([^\']+)\')')
        bare_word_re = re.compile(r":word\[([^\]]+)\](?!\{[^}]*\bkey=)")

        for md_path in MD_DIR.rglob("*.md"):
            orig = md_path.read_text(encoding="utf-8")
            text = orig
            for mapping in (to_tmp, from_tmp):
                def repl_key(m: re.Match[str], mp: Dict[str, str] = mapping) -> str:
                    k = m.group(2) or m.group(3) or ""
                    nk = mp.get(k, k)
                    return f'{m.group(1)}"{nk}"'

                def repl_bare(m: re.Match[str], mp: Dict[str, str] = mapping) -> str:
                    k = m.group(1)
                    nk = mp.get(k, k)
                    return f":word[{nk}]"

                text = key_attr_re.sub(repl_key, text)
                text = bare_word_re.sub(repl_bare, text)
            if text != orig:
                md_path.write_text(text, encoding="utf-8")

        # 5. Rename markdown/words/<old>.md via two-phase temp names
        word_md_dir = MD_DIR / "words"
        if word_md_dir.exists():
            for old_k, tmp in to_tmp.items():
                p = word_md_dir / f"{old_k}.md"
                if p.exists():
                    p.rename(word_md_dir / f"{tmp}.md")
            for tmp, new_k in from_tmp.items():
                p = word_md_dir / f"{tmp}.md"
                if p.exists():
                    p.rename(word_md_dir / f"{new_k}.md")

        self.reload_words_and_relations()


def format_cascade(members: List[str], mapping: Dict[str, str], outside_used: Dict[str, str]) -> Tuple[str, List[str]]:
    parts = []
    collisions = []
    for k in members:
        sp = mapping[k]
        parts.append(sp)
        if sp in outside_used:
            collisions.append(f"{sp} (used by {outside_used[sp]})")
    return " | ".join(parts), collisions


def run_uncoined(lex: LexiconData) -> None:
    uncoined_keys = [k for k in lex.word_order if not lex.words[k].spelling]
    if not uncoined_keys:
        print("All words already have spellings!")
        return

    print(f"Assigning spellings to {len(uncoined_keys)} uncoined words. Changes save after each choice.")
    print("Keys: [1-6] pick candidate | [r] redraw 6 | [m] manual spelling | [s] skip | [q] quit\n")

    i = 0
    while i < len(uncoined_keys):
        wkey = uncoined_keys[i]
        w = lex.words[wkey]
        shape = lex.cat_shape[w.category]
        outside_used = lex.used_spellings({wkey})
        feats = f"  [{','.join(w.sound_features)}]" if w.sound_features else ""

        print("=" * 72)
        print(f"[{i + 1}/{len(uncoined_keys)}] category: {w.category} ({shape})  |  key: {wkey}{feats}")
        print(f"   {w.definitions}")
        if w.origins:
            print(f"   origin: {w.origins}")

        cands = lex.draw_weighted_single(wkey, count=6)
        while True:
            if cands:
                print("\nCandidates: " + "  ".join(f"[{idx + 1}] {c}" for idx, c in enumerate(cands)))
            else:
                print("\nNo available candidates for this shape.")

            try:
                raw = input("Choose [1-6], [r]edraw, [m]anual, [s]kip, [q]uit: ").strip().lower()
            except (EOFError, KeyboardInterrupt):
                print("\nExiting.")
                return

            if raw == "q":
                print("Done.")
                return
            if raw == "s":
                i += 1
                break
            if raw == "r":
                cands = lex.draw_weighted_single(wkey, count=6)
                continue
            if raw == "m":
                sp_in = input(f"  Enter spelling for '{wkey}' [{shape}]: ").strip().lower()
                if not sp_in:
                    continue
                if not lex.matches_shape(sp_in, shape):
                    print(f"  Invalid: '{sp_in}' does not match shape {shape}.")
                    continue
                if sp_in in outside_used:
                    confirm = input(f"  '{sp_in}' collides with '{outside_used[sp_in]}'. Force? [y/N]: ").strip().lower()
                    if confirm != "y":
                        continue
                lex.apply_rename_map({wkey: sp_in})
                print(f"  -> Saved: {wkey} -> {sp_in}")
                i += 1
                break
            if raw.isdigit():
                pick = int(raw)
                if 1 <= pick <= len(cands):
                    chosen = cands[pick - 1]
                    lex.apply_rename_map({wkey: chosen})
                    print(f"  -> Saved: {wkey} -> {chosen}")
                    i += 1
                    break
            print("  Unrecognized choice.")

    print("\nFinished all uncoined words!")


def run_auto_uncoined(lex: LexiconData) -> None:
    uncoined_keys = [k for k in lex.word_order if not lex.words[k].spelling]
    if not uncoined_keys:
        print("All words already have spellings!")
        return

    print(f"Auto-assigning spellings to {len(uncoined_keys)} uncoined words:\n")
    assigned = 0
    for wkey in uncoined_keys:
        w = lex.words[wkey]
        cands = lex.draw_weighted_single(wkey, count=1)
        if not cands:
            print(f"  [SKIP] {wkey} ({w.category}): no available spellings")
            continue
        chosen = cands[0]
        lex.apply_rename_map({wkey: chosen})
        print(f"  {chosen:<5} <- {wkey} ({w.category}: {w.gloss})")
        assigned += 1
    print(f"\nDone! Auto-assigned {assigned}/{len(uncoined_keys)} words.")


def main() -> None:
    parser = argparse.ArgumentParser(description="Interactive quadrad & uncoined spelling assigner for app/data/")
    parser.add_argument("--all", action="store_true", help="Review all quadrads, including already-synced ones")
    parser.add_argument("--uncoined", action="store_true", help="Assign spellings to remaining uncoined words")
    parser.add_argument("--auto-uncoined", action="store_true", help="Randomly auto-assign all remaining uncoined words")
    parser.add_argument("--check", action="store_true", help="Print status report without prompting")
    args = parser.parse_args()

    lex = LexiconData()
    if args.auto_uncoined:
        run_auto_uncoined(lex)
        return
    if args.uncoined:
        run_uncoined(lex)
        return
    quadrads = lex.get_quadrads()
    synced_count = sum(1 for q in quadrads if lex.is_quadrad_synced(q))

    if args.check:
        print(f"Found {len(quadrads)} complement/x_transform groups ({synced_count} synced, {len(quadrads) - synced_count} out of sync):\n")
        for idx, members in enumerate(quadrads, start=1):
            status = "OK  " if lex.is_quadrad_synced(members) else "SYNC"
            desc = " | ".join(
                f"{lex.words[k].spelling or '(uncoined)'}:{lex.words[k].gloss}" for k in members
            )
            print(f"  {idx:2d}. [{status}] ({lex.words[members[0]].category}) {desc}")
        return

    queue = [q for q in quadrads if args.all or not lex.is_quadrad_synced(q)]
    if not queue:
        print(f"All {len(quadrads)} quadrads are already in sync! (Use --all to review them anyway.)")
        return

    print(f"Reviewing {len(queue)} of {len(quadrads)} quadrads. Changes save after each choice.")
    print("Keys: [1-4] choose option | [r] roll 4 weighted random | [m] manual spelling | [s] skip | [q] quit\n")

    i = 0
    while i < len(queue):
        # Re-fetch current keys in case earlier renames didn't touch this component (components are disjoint)
        members = queue[i]
        outside_used = lex.used_spellings(set(members))
        cat = lex.words[members[0]].category
        shape = lex.cat_shape[cat]

        print("=" * 72)
        print(f"[{i + 1}/{len(queue)}] category: {cat} ({shape})  |  members:")
        for idx, k in enumerate(members, start=1):
            w = lex.words[k]
            feats = f" [{','.join(w.sound_features)}]" if w.sound_features else ""
            print(f"   ({idx}) {w.spelling or '(uncoined)':<6}  {w.definitions}{feats}")

        # Build options 1..len(members) from existing spellings
        options: List[Tuple[str, Optional[Dict[str, str]], List[str], Optional[str]]] = []
        print("\nCascade from existing spelling:")
        for idx, k in enumerate(members, start=1):
            w = lex.words[k]
            if not w.spelling:
                options.append((f"from ({idx})", None, [], "no spelling yet"))
                print(f"  [{idx}] (no spelling)")
                continue
            cascaded, err = lex.cascade_from(members, k, w.spelling)
            if err or not cascaded:
                options.append((f"from ({idx}) {w.spelling}", None, [], err))
                print(f"  [{idx}] from '{w.spelling}' -> INVALID: {err}")
            else:
                preview, colls = format_cascade(members, cascaded, outside_used)
                options.append((f"from ({idx}) {w.spelling}", cascaded, colls, None))
                notes: List[str] = []
                self_letters = lex.self_complementing_letters(w.spelling)
                if self_letters:
                    notes.append(f"self-comp: {','.join(self_letters)}")
                if colls:
                    notes.append(f"!! COLLIDES: {', '.join(colls)}")
                note_str = f"  ({'; '.join(notes)})" if notes else ""
                print(f"  [{idx}] {preview}{note_str}")

        random_opts: List[Dict[str, str]] = []

        while True:
            prompt = "\nChoose [1-" + str(len(options)) + "], [r]andom, [m]anual, [s]kip, [q]uit: "
            try:
                raw = input(prompt).strip().lower()
            except (EOFError, KeyboardInterrupt):
                print("\nExiting.")
                return

            if raw == "q":
                print("Done.")
                return
            if raw == "s":
                i += 1
                break
            if raw == "r":
                random_opts = lex.draw_weighted_candidates(members, count=4)
                if not random_opts:
                    print("  No collision-free random candidates available for this shape.")
                    continue
                print("\nWeighted random candidates (pick a/b/c/d):")
                for r_idx, cand_map in enumerate(random_opts):
                    letter = chr(ord("a") + r_idx)
                    preview, _ = format_cascade(members, cand_map, outside_used)
                    print(f"  [{letter}] {preview}")
                continue
            if raw in ("a", "b", "c", "d") and random_opts:
                r_idx = ord(raw) - ord("a")
                if r_idx < len(random_opts):
                    chosen = random_opts[r_idx]
                    lex.apply_rename_map(chosen)
                    preview, _ = format_cascade(members, chosen, {})
                    print(f"  -> Saved: {preview}")
                    i += 1
                    break
            if raw == "m":
                sp_in = input(f"  Enter spelling for ({members[0]}: {lex.words[members[0]].gloss}) [{shape}]: ").strip().lower()
                if not sp_in:
                    continue
                cascaded, err = lex.cascade_from(members, members[0], sp_in)
                if err or not cascaded:
                    print(f"  Invalid: {err}")
                    continue
                preview, colls = format_cascade(members, cascaded, outside_used)
                if colls:
                    print(f"  Warning — collides with: {', '.join(colls)}")
                confirm = input(f"  Apply '{preview}'? [y/N]: ").strip().lower()
                if confirm == "y":
                    lex.apply_rename_map(cascaded)
                    print(f"  -> Saved: {preview}")
                    i += 1
                    break
                continue
            if raw.isdigit():
                pick = int(raw)
                if 1 <= pick <= len(options):
                    _, cascaded, colls, err = options[pick - 1]
                    if err or not cascaded:
                        print(f"  Cannot apply option [{pick}]: {err}")
                        continue
                    if colls:
                        confirm = input(f"  Option [{pick}] collides with {', '.join(colls)}. Force? [y/N]: ").strip().lower()
                        if confirm != "y":
                            continue
                    lex.apply_rename_map(cascaded)
                    preview, _ = format_cascade(members, cascaded, {})
                    print(f"  -> Saved: {preview}")
                    i += 1
                    break
            print("  Unrecognized choice.")

    print("\nFinished all quadrads!")


if __name__ == "__main__":
    main()
