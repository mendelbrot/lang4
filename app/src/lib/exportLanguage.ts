import type { LexiconSnapshot } from './lexicon'
import { parseFormulaTokens } from './tokens'
import { slugify } from './spellingRules'

export interface ExportFile {
  path: string
  content: string
}

const WORD_ID_DIRECTIVE_RE = /:word\[([^\]]*)\]\{([^}]*)\}/g
const ID_ATTR_RE = /\bid=(?:"([^"]+)"|'([^']+)'|([^\s}]+))/

function psvCell(val: string | null | undefined): string {
  if (!val) return ''
  return val.replace(/\r?\n/g, ' ').replace(/\|/g, '/').trim()
}

function makePsv(header: string[], rows: string[][]): string {
  const lines = [header.join('|')]
  for (const r of rows) {
    lines.push(r.map(psvCell).join('|'))
  }
  return lines.join('\n') + '\n'
}

function serializeFormula(
  raw: unknown,
  wordKeyById: Map<string, string>
): string {
  const tokens = parseFormulaTokens(raw)
  if (tokens.length === 0) return ''
  const parts: string[] = []
  for (const tok of tokens) {
    if (tok.type === 'word') {
      const k = wordKeyById.get(tok.word_id)
      if (k) parts.push(k)
    } else if (tok.type === 'special') {
      if (tok.value === 'dash') parts.push('$D')
      else if (tok.value === 'space') parts.push('$S')
      else if (tok.value === 'newline') parts.push('$N')
    } else if (tok.type === 'literal' && tok.text.trim()) {
      parts.push(tok.text.trim())
    }
  }
  return parts.join(' ')
}

function convertMdIdsToKeys(
  md: string,
  wordKeyById: Map<string, string>
): string {
  if (!md.trim()) return ''
  return (
    md
      .trim()
      .replace(WORD_ID_DIRECTIVE_RE, (full, label: string, rawAttrs: string) => {
        const idMatch = ID_ATTR_RE.exec(rawAttrs)
        if (!idMatch) return full
        const wid = (idMatch[1] || idMatch[2] || idMatch[3] || '').trim()
        const wkey = wordKeyById.get(wid)
        if (!wkey) return full
        const rest = rawAttrs.replace(ID_ATTR_RE, '').trim()
        if (label.trim() === wkey && !rest) {
          return `:word[${wkey}]`
        }
        const attrs = `key="${wkey}"${rest ? ` ${rest}` : ''}`
        return `:word[${label}]{${attrs}}`
      }) + '\n'
  )
}

function fileBanner(relPath: string): string {
  const middle = `# ${relPath} #`
  const border = '#'.repeat(middle.length)
  return `${border}\n${middle}\n${border}`
}

/**
 * Exact inverse of app/scripts/generate_seed.py.
 * Converts a LexiconSnapshot into the ordered list of PSV and Markdown files
 * matching app/data/ with zero UUIDs.
 */
export function buildExportFiles(snapshot: LexiconSnapshot): ExportFile[] {
  const files: ExportFile[] = []

  const soundFeaturesById = new Map(snapshot.sound_features.map((sf) => [sf.id, sf]))
  const phonemesById = new Map(snapshot.phonemes.map((p) => [p.id, p]))
  const categoriesById = new Map(snapshot.categories.map((c) => [c.id, c]))
  const groupsById = new Map(snapshot.groups.map((g) => [g.id, g]))
  const relTypesById = new Map(snapshot.relation_types.map((rt) => [rt.id, rt]))

  const featureNamesByPhonemeId = new Map<string, string[]>()
  for (const psf of snapshot.phoneme_sound_features) {
    const name = soundFeaturesById.get(psf.sound_feature_id)?.name
    if (!name) continue
    const list = featureNamesByPhonemeId.get(psf.phoneme_id) ?? []
    list.push(name)
    featureNamesByPhonemeId.set(psf.phoneme_id, list)
  }

  const featureNamesByWordId = new Map<string, string[]>()
  for (const wsf of snapshot.word_sound_features) {
    const name = soundFeaturesById.get(wsf.sound_feature_id)?.name
    if (!name) continue
    const list = featureNamesByWordId.get(wsf.word_id) ?? []
    list.push(name)
    featureNamesByWordId.set(wsf.word_id, list)
  }

  const typeRank: Record<string, number> = { function: 0, content: 1 }
  const sortedCats = [...snapshot.categories].sort(
    (a, b) =>
      (typeRank[a.type] ?? 99) - (typeRank[b.type] ?? 99) ||
      a.sort_order - b.sort_order ||
      a.slug.localeCompare(b.slug)
  )
  const catOrder = new Map(sortedCats.map((c, i) => [c.id, i]))

  const sortedWords = [...snapshot.words].sort(
    (a, b) =>
      (catOrder.get(a.category_id) ?? 999) - (catOrder.get(b.category_id) ?? 999) ||
      a.sort_order - b.sort_order ||
      (a.spelling ?? '').localeCompare(b.spelling ?? '') ||
      a.id.localeCompare(b.id)
  )

  // Assign deterministic, unique human-readable word keys (spelling when coined, slugified gloss when uncoined)
  const wordKeyById = new Map<string, string>()
  const usedWordKeys = new Set<string>()
  for (const w of sortedWords) {
    const sp = w.spelling?.trim().toLowerCase() ?? ''
    if (sp) {
      wordKeyById.set(w.id, sp)
      usedWordKeys.add(sp)
    }
  }
  for (const w of sortedWords) {
    if (wordKeyById.has(w.id)) continue
    const base = slugify(w.definition[0] ?? '') || 'word'
    let candidate = base
    let n = 2
    while (usedWordKeys.has(candidate)) {
      candidate = `${base}-${n}`
      n++
    }
    wordKeyById.set(w.id, candidate)
    usedWordKeys.add(candidate)
  }

  // 1. 01-sound-features.psv
  const sortedSF = [...snapshot.sound_features].sort((a, b) => a.name.localeCompare(b.name))
  files.push({
    path: '01-sound-features.psv',
    content: makePsv(
      ['name', 'opposite', 'description'],
      sortedSF.map((sf) => [
        sf.name,
        sf.opposite_feature_id ? soundFeaturesById.get(sf.opposite_feature_id)?.name ?? '' : '',
        sf.description,
      ])
    ),
  })

  // 2. 02-phonemes.psv
  const posRank: Record<string, number> = { onset: 0, vowel: 1, coda: 2 }
  const sortedPhonemes = [...snapshot.phonemes].sort(
    (a, b) => posRank[a.position] - posRank[b.position] || a.character.localeCompare(b.character)
  )
  files.push({
    path: '02-phonemes.psv',
    content: makePsv(
      ['position', 'character', 'stroke_segments', 'complement', 'sound_features'],
      sortedPhonemes.map((p) => [
        p.position,
        p.character,
        p.stroke_segments.join('-'),
        phonemesById.get(p.complement_phoneme_id)?.character ?? '',
        (featureNamesByPhonemeId.get(p.id) ?? []).sort().join(','),
      ])
    ),
  })

  // 3. 03-categories.psv
  files.push({
    path: '03-categories.psv',
    content: makePsv(
      ['slug', 'name', 'type', 'shape', 'description'],
      sortedCats.map((c) => [c.slug, c.name, c.type, c.shape, c.description])
    ),
  })

  // 4. 04-groups.psv
  const sortedGroups = [...snapshot.groups].sort(
    (a, b) =>
      (catOrder.get(a.category_id) ?? 999) - (catOrder.get(b.category_id) ?? 999) ||
      a.sort_order - b.sort_order ||
      a.slug.localeCompare(b.slug)
  )
  files.push({
    path: '04-groups.psv',
    content: makePsv(
      ['slug', 'name', 'category', 'description'],
      sortedGroups.map((g) => [
        g.slug,
        g.name,
        categoriesById.get(g.category_id)?.slug ?? '',
        g.description,
      ])
    ),
  })

  // 5. 05-relation-types.psv
  const sortedRelTypes = [...snapshot.relation_types].sort((a, b) =>
    a.slug.localeCompare(b.slug)
  )
  files.push({
    path: '05-relation-types.psv',
    content: makePsv(
      [
        'slug',
        'name',
        'forward_label',
        'reverse_label',
        'is_symmetric',
        'is_one_to_one',
        'spelling_rule',
        'description',
      ],
      sortedRelTypes.map((rt) => [
        rt.slug,
        rt.name,
        rt.forward_label,
        rt.reverse_label,
        String(rt.is_symmetric),
        String(rt.is_one_to_one),
        rt.spelling_rule,
        rt.description,
      ])
    ),
  })

  // 6. 06-examples.psv
  const sortedExamples = [...snapshot.examples].sort(
    (a, b) =>
      a.sort_order - b.sort_order ||
      a.english.localeCompare(b.english) ||
      a.id.localeCompare(b.id)
  )
  const exKeyById = new Map<string, string>()
  const exRows: string[][] = []
  sortedExamples.forEach((ex, idx) => {
    const key = `e${String(idx + 1).padStart(4, '0')}`
    exKeyById.set(ex.id, key)
    exRows.push([
      key,
      serializeFormula(ex.formula_tokens, wordKeyById),
      ex.english,
      ex.tokipona,
      ex.ithkuil,
    ])
  })
  files.push({
    path: '06-examples.psv',
    content: makePsv(['key', 'formula', 'english', 'tokipona', 'ithkuil'], exRows),
  })

  // 7. 07-pages.psv
  const sortedPages = [...snapshot.pages].sort(
    (a, b) => a.sort_order - b.sort_order || a.slug.localeCompare(b.slug)
  )
  files.push({
    path: '07-pages.psv',
    content: makePsv(
      ['slug', 'title'],
      sortedPages.map((pg) => [pg.slug, pg.title])
    ),
  })

  // 8. words/01-function.psv & words/02-content.psv
  const wordHeader = [
    'key',
    'category',
    'spelling',
    'definitions',
    'origins',
    'derivation',
    'sound_features',
  ]
  const funcRows: string[][] = []
  const contRows: string[][] = []
  for (const w of sortedWords) {
    const cat = categoriesById.get(w.category_id)
    if (!cat) continue
    const sp = w.spelling?.trim().toLowerCase() ?? ''
    const keyCol = sp ? '' : wordKeyById.get(w.id) ?? ''
    const row = [
      keyCol,
      cat.slug,
      sp,
      w.definition.join('; '),
      w.origins,
      serializeFormula(w.derivation, wordKeyById),
      (featureNamesByWordId.get(w.id) ?? []).sort().join(','),
    ]
    if (cat.type === 'function') funcRows.push(row)
    else contRows.push(row)
  }
  files.push({ path: 'words/01-function.psv', content: makePsv(wordHeader, funcRows) })
  files.push({ path: 'words/02-content.psv', content: makePsv(wordHeader, contRows) })

  // 9. bridge-tables/*
  const wordOrder = new Map(sortedWords.map((w, i) => [w.id, i]))
  const groupOrder = new Map(sortedGroups.map((g, i) => [g.id, i]))

  const sortedWG = [...snapshot.word_groups].sort(
    (a, b) =>
      (groupOrder.get(a.group_id) ?? 999) - (groupOrder.get(b.group_id) ?? 999) ||
      (wordOrder.get(a.word_id) ?? 999) - (wordOrder.get(b.word_id) ?? 999)
  )
  files.push({
    path: 'bridge-tables/word-groups.psv',
    content: makePsv(
      ['word', 'group'],
      sortedWG
        .map((wg) => [
          wordKeyById.get(wg.word_id) ?? '',
          groupsById.get(wg.group_id)?.slug ?? '',
        ])
        .filter(([w, g]) => Boolean(w && g))
    ),
  })

  const sortedRels = [...snapshot.word_relations].sort((a, b) => {
    const ta = relTypesById.get(a.relation_type_id)?.slug ?? ''
    const tb = relTypesById.get(b.relation_type_id)?.slug ?? ''
    return (
      ta.localeCompare(tb) ||
      (wordOrder.get(a.source_word_id) ?? 999) - (wordOrder.get(b.source_word_id) ?? 999) ||
      (wordOrder.get(a.target_word_id) ?? 999) - (wordOrder.get(b.target_word_id) ?? 999)
    )
  })
  files.push({
    path: 'bridge-tables/word-relations.psv',
    content: makePsv(
      ['source', 'relation_type', 'target'],
      sortedRels
        .map((r) => [
          wordKeyById.get(r.source_word_id) ?? '',
          relTypesById.get(r.relation_type_id)?.slug ?? '',
          wordKeyById.get(r.target_word_id) ?? '',
        ])
        .filter(([s, rt, t]) => Boolean(s && rt && t))
    ),
  })

  const sortedWE = [...snapshot.word_examples].sort((a, b) => {
    const ea = exKeyById.get(a.example_id) ?? ''
    const eb = exKeyById.get(b.example_id) ?? ''
    return (
      ea.localeCompare(eb) ||
      (wordOrder.get(a.word_id) ?? 999) - (wordOrder.get(b.word_id) ?? 999) ||
      a.highlight.localeCompare(b.highlight)
    )
  })
  files.push({
    path: 'bridge-tables/word-examples.psv',
    content: makePsv(
      ['example', 'word', 'highlight'],
      sortedWE
        .map((we) => [
          exKeyById.get(we.example_id) ?? '',
          wordKeyById.get(we.word_id) ?? '',
          we.highlight,
        ])
        .filter(([e, w]) => Boolean(e && w))
    ),
  })

  const sortedEG = [...snapshot.example_groups].sort((a, b) => {
    const ga = groupOrder.get(a.group_id) ?? 999
    const gb = groupOrder.get(b.group_id) ?? 999
    const ea = exKeyById.get(a.example_id) ?? ''
    const eb = exKeyById.get(b.example_id) ?? ''
    return ga - gb || ea.localeCompare(eb)
  })
  files.push({
    path: 'bridge-tables/example-groups.psv',
    content: makePsv(
      ['example', 'group'],
      sortedEG
        .map((eg) => [
          exKeyById.get(eg.example_id) ?? '',
          groupsById.get(eg.group_id)?.slug ?? '',
        ])
        .filter(([e, g]) => Boolean(e && g))
    ),
  })

  // 10. markdown/*
  for (const pg of sortedPages) {
    const body = convertMdIdsToKeys(pg.body_md, wordKeyById)
    if (body) files.push({ path: `markdown/pages/${pg.slug}.md`, content: body })
  }
  for (const c of sortedCats) {
    const body = convertMdIdsToKeys(c.expanded_md, wordKeyById)
    if (body) files.push({ path: `markdown/categories/${c.slug}.md`, content: body })
  }
  for (const g of sortedGroups) {
    const body = convertMdIdsToKeys(g.expanded_md, wordKeyById)
    if (body) files.push({ path: `markdown/groups/${g.slug}.md`, content: body })
  }
  for (const w of sortedWords) {
    const body = convertMdIdsToKeys(w.expanded_md, wordKeyById)
    const wkey = wordKeyById.get(w.id)
    if (body && wkey) files.push({ path: `markdown/words/${wkey}.md`, content: body })
  }

  return files
}

/**
 * Formats all exported app/data/ files into a single plaintext document
 * for the /export page, separated by boxed filename headers.
 */
export function formatLanguageExport(snapshot: LexiconSnapshot): string {
  const files = buildExportFiles(snapshot)
  return (
    files
      .map((f) => `${fileBanner(f.path)}\n\n${f.content.trimEnd()}`)
      .join('\n\n') + '\n'
  )
}
