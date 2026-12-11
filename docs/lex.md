# `lex` — ZirKekPeMim Lexicon & Category Refactoring Manual

## NAME

`scripts/lex.py` — interactive shell and CLI for adding, reordering, transferring, renaming, and deleting categories and words with atomic ID and reference updates.

---

## SYNOPSIS

```bash
# Interactive shell (with readline arrow-key history)
./venv/bin/python scripts/lex.py

# Single-shot CLI invocation
./venv/bin/python scripts/lex.py <command> [arguments...]
```

---

## DESCRIPTION

Because ZirKekPeMim uses positional IDs (`c1.07` → `g07.01`, `c2.01` → `r01.01`), inserting, deleting, or moving a category or word shifts downstream IDs across multiple tables and Markdown files.

`lex.py` performs structural edits in memory, computes the full `old_id -> new_id` permutation map, and applies every update **simultaneously in one atomic pass** across:

- `data/01-categories.psv` (`id`, `notes`)
- `data/02-grammar.psv` (`id`, `category`, `definition`, `notes`)
- `data/03-roots.psv` (`id`, `category`, `definition`, `notes`)
- `data/04-examples.psv` (`formula`, including starred `*gXX.YY` tokens; `zirkekpemim` on spelling renames)
- `data/05-word-example-connections.psv` (`word`)
- `data/site-content/pages/*.md` (inline ID references and `sp("...")` calls)
- `data/site-content/definitions/categories/*.md` (two-phase safe filename rename, YAML `id:` / `name:`, and inline IDs)
- `data/site-content/definitions/words/*.md` (two-phase safe filename rename, YAML `id:` / `short:`, and inline IDs)

Mutating commands intentionally **do not** rebuild `glyphs/*.svg` or `site/index.html` automatically, keeping rapid batches of edits instantaneous. Run `build` inside `lex>` (or `python scripts/html_pipeline.py`) whenever you want to regenerate the site.

---

## CONVENTIONS

### IDs & Shorthand
- **Grammar categories (`c1`):** `c1.01`, `c1.02`, … → words in `02-grammar.psv` numbered `g01.01`, `g02.01`, …
- **Domain categories (`c2`):** `c2.01`, `c2.02`, … → words in `03-roots.psv` numbered `r01.01`, `r02.01`, …
- Commands accept unpadded shorthand (`c1.2` → `c1.02`, `g1.3` → `g01.03`, `1` or `grammar` → `c1`, `2` or `domain` → `c2`).
- All positional indices (`-i #`, `<from_idx>`, `<to_idx>`) are **1-based**.

### Syllable Shapes (`CV`, `VN`, `CVN`)
Each category in `01-categories.psv` declares its syllable `shape`:
- **`CV`**: onset `C` (`m n b p d t g k v f j c z s h w r l y`) + vowel `V` (`i e a o u`). `x`-derived form: `CVx`.
- **`VN`**: vowel `V` (`i e a o u`) + coda `N` (`m n b p d t g k v f c s r l`). `x`-derived form: `xVN`.
- **`CVN`**: onset `C` + vowel `V` + coda `N` (`x` is excluded and reserved for `x`-derivations).

### Live Spellings in Markdown (`sp("id")`)
Site Markdown files are rendered through Jinja before CommonMark. Always reference word spellings in prose via `sp("id")` rather than hardcoding spellings:

```markdown
activated with transitive (`{{ sp("g02.03") }}`) verbs on an accusative (`{{ sp("g01.02") }}`) object.
```

- Starred `x`-derived spellings are also supported: `` `{{ sp("*g01.01") }}` `` → `` `xes` ``.
- When `lex.py` reorders IDs, `sp("g02.03")` is remapped automatically; when `lex.py` renames a spelling, `sp(...)` automatically pulls the new spelling on the next `build`.

### Example Formula Bijection (`04-examples.psv`)
- Spaces separate orthographic word chunks; `-` joins concatenated morphemes/punctuation inside a chunk:
  - `MiEs WifGuAt YipOm WolZomViMiOs.` ↔ `g07.01-g01.01 r03.05-g03.01-g02.03 r04.06-g01.02 r07.01-r05.14-g09.08-g07.01-g01.04-$D`
- Starred grammar words: `*g01.01` ↔ `Xes`.
- Special punctuation codes:
  - `$D` ↔ `.` (dash glyph `_DASH.svg`)
  - `$S` ↔ `_` (empty space glyph `_SPACE.svg`)
  - `$N` ↔ `\n` (line break, written ` $N ` between lines in `formula` and `\n` in PSV `zirkekpemim`)

---

## COMMAND REFERENCE

### `list` (alias: `ls`)
Inspect categories or the words inside a category.

```text
list
list <c1 | c2>
list <cat_id>
```

**Examples:**
```text
lex> list
lex> list c1
lex> list c1.01
```

---

### `show`
Display all PSV fields and the associated Markdown path (if any) for a category or word.

```text
show <cat_id | word_id>
```

**Examples:**
```text
lex> show c1.02
lex> show g01.01
```

---

### `add word`
Append a blank word to a category, or insert it at a 1-based position `-i #` (shifting subsequent words down).

```text
add word <cat_id> [short] [-i #]
```

- `[short]`: optional short gloss (multi-word allowed with or without quotes).
- `-i #`, `--index #`: optional 1-based insertion index (`1 .. N+1`). Defaults to appending at `N+1`.

**Examples:**
```text
lex> add word c1.02
lex> add word c1.02 middle voice
lex> add word c1.02 "middle voice" -i 3
```

---

### `add cat`
Append a new category to `c1` (grammar) or `c2` (domain), or insert it at `-i #` (cascading subsequent category and word IDs).

```text
add cat <c1 | c2> [name] [-i #] [-s CV|VN|CVN]
```

- `[name]`: optional category name.
- `-i #`, `--index #`: optional 1-based index within `c1` or `c2`. Defaults to appending.
- `-s SHAPE`, `--shape SHAPE`: syllable shape (`CV`, `VN`, or `CVN`). Defaults to `CV` for `c1` and `CVN` for `c2`.

**Examples:**
```text
lex> add cat c1 focus -i 7
lex> add cat c1 alignment -i 3 -s VN
lex> add cat c2 ecology
```

---

### `move word`
Reorder a word within its current category. Accepts either `<cat_id> <from_idx>` or `<word_id>`, with optional `->`.

```text
move word <cat_id> <from_idx> [->] <to_idx>
move word <word_id> [->] <to_idx>
```

Moving `7 -> 3` places item `7` at slot `3` and shifts `3 -> 4`, `4 -> 5`, `5 -> 6`, `6 -> 7`.

**Examples:**
```text
lex> move word c1.01 7 -> 3
lex> move word g01.07 -> 3
```

---

### `move cat`
Reorder a category within `c1` or within `c2` (scoped to its major group), cascading all child word IDs (`gXX.*` or `rXX.*`) and references.

```text
move cat <c1 | c2> <from_idx> [->] <to_idx>
move cat <cat_id> [->] <to_idx>
```

**Examples:**
```text
lex> move cat c1 7 -> 3
lex> move cat c1.07 -> 3
lex> move cat c2 8 4
```

---

### `transfer word`
Transfer a word from its current category into a different category. **Only permitted when both categories have the same syllable `shape` (`CV`, `VN`, or `CVN`).**

```text
transfer word <word_id> <target_cat_id> [-i #]
```

- Closes the ID gap in the source category and appends to `<target_cat_id>` (or inserts at 1-based `-i #`), remapping all references in one pass.

**Examples:**
```text
lex> transfer word g08.11 c1.10
lex> transfer word g08.11 c1.10 -i 4
```

---

### `rename word`
Change a word's phonetic `spelling` (explicitly or via an interactive tag-weighted candidate dealer) and/or update its `short` label and `.md` filename.

```text
rename word <word_id> [new_spelling] [--short <new_short>]
```

- **With `new_spelling`:** validates the spelling against the category's `shape` (`CV`, `VN`, `CVN`) and ensures zero collision across all words and `x`-transforms, updates the PSV, and runs `sync to-text` so `04-examples.psv` reflects the new spelling.
- **Without `new_spelling` (and without `--short`):** deals 8 tag-scored unused candidates using `assign_sounds.py` weights. Choose `1`–`8`, `r` to reroll, `c` (or type a spelling directly) for custom input, or `q` to cancel.
- **With `--short <new_short>`:** updates `short` in the PSV, updates `short:` in `definitions/words/<id>-*.md` frontmatter, and renames the `.md` file to `<id>-<slug>.md`.

**Examples:**
```text
lex> rename word g01.03              # interactive random picker
lex> rename word g01.03 il           # explicit spelling
lex> rename word g01.03 --short "experiencer"
lex> rename word g01.03 il --short "experiencer"
```

---

### `rename cat`
Rename a category (updating `01-categories.psv`, `name:` frontmatter, and renaming `definitions/categories/<id>-*.md`). Optionally updates `shape` if no words in the category have assigned spellings yet.

```text
rename cat <cat_id> <new_name> [-s CV|VN|CVN]
```

**Examples:**
```text
lex> rename cat c1.03 "tense and aspect"
lex> rename cat c1.13 clause-link -s VN
```

---

### `delete word`
Delete a word, remove its `.md` definition file and `05-word-example-connections.psv` rows, and close the ID gap in its category.

```text
delete word <word_id> [-f | --force]
```

- Checks `04-examples.psv`, `05-word-example-connections.psv`, other PSV definitions, and `.md` files first. If external references or a `.md` definition exist, prompts for confirmation (or requires `-f` in non-interactive CLI mode).

**Examples:**
```text
lex> delete word g02.07
lex> delete word g02.07 -f
```

---

### `delete cat`
Delete a category and close the category ID gap in `c1` or `c2`.

```text
delete cat <cat_id> [-f | --force]
```

- **Only proceeds automatically if the category is empty** (0 words and 0 external references).
- If the category contains words (or is referenced externally), requires interactive `[y/N]` confirmation or `-f` / `--force`.

**Examples:**
```text
lex> delete cat c1.13
lex> delete cat c1.13 -f
```

---

### `sync` & `build`
Convenience commands inside `lex>` (or via CLI):

```text
sync to-formula    # regenerate 04-examples.psv `formula` from `zirkekpemim`
sync to-text       # regenerate 04-examples.psv `zirkekpemim` from `formula`
build              # run assign_sounds -> generate_glyphs -> generate_html
```

---

## TYPICAL WORKFLOW

```text
$ ./venv/bin/python scripts/lex.py
lex> list c1.02
lex> add word c1.02 "middle voice" -i 5
lex> rename word g02.05
Candidates for g02.05 (middle voice) [shape=VN, current=(empty), tags=none]:
  [1] il   [2] ep   [3] ud   [4] al   [5] up   [6] em   [7] ol   [8] ir
Pick [1-8], [r]eroll, [c]ustom spelling, or [q]uit: 2
Renamed g02.05 spelling: '' -> 'ep'.
lex> move word c1.02 5 -> 3
lex> build
lex> quit
```
