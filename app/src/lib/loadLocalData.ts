import type { Enums, Tables } from './database.types'
import type { LexiconSnapshot } from './lexicon'
import type { FormulaToken } from './tokens'

const rawPsvFiles = import.meta.glob('../../data/**/*.psv', {
  query: '?raw',
  import: 'default',
  eager: true,
}) as Record<string, string>

const rawMdFiles = import.meta.glob('../../data/markdown/**/*.md', {
  query: '?raw',
  import: 'default',
  eager: true,
}) as Record<string, string>

const EPOCH = '1970-01-01T00:00:00.000Z'
const WORD_DIRECTIVE_RE = /:word\[([^\]]*)\](?:\{([^}]*)\})?/g
const KEY_ATTR_RE = /\bkey=(?:"([^"]+)"|'([^']+)'|([^\s}]+))/

function getPsvByRelPath(rel: string): string {
  const suffix = `/data/${rel}`
  for (const [k, v] of Object.entries(rawPsvFiles)) {
    if (k.endsWith(suffix)) return v
  }
  return ''
}

function getMdByRelPath(rel: string): string {
  const suffix = `/data/markdown/${rel}`
  for (const [k, v] of Object.entries(rawMdFiles)) {
    if (k.endsWith(suffix)) return v.trim()
  }
  return ''
}

function parsePsv(raw: string): Record<string, string>[] {
  if (!raw.trim()) return []
  const lines = raw.split(/\r?\n/)
  const headerLine = lines[0]
  if (!headerLine) return []
  const headers = headerLine.split('|').map((h) => h.trim())
  const rows: Record<string, string>[] = []
  for (let i = 1; i < lines.length; i++) {
    const line = lines[i]
    if (!line.trim()) continue
    const cells = line.split('|')
    const row: Record<string, string> = {}
    let hasAny = false
    for (let j = 0; j < headers.length; j++) {
      const val = (cells[j] ?? '').trim()
      row[headers[j]] = val
      if (val) hasAny = true
    }
    if (hasAny) rows.push(row)
  }
  return rows
}

function resolveMdDirectives(
  md: string,
  wordIdByKey: Map<string, string>
): string {
  if (!md) return ''
  return md.replace(WORD_DIRECTIVE_RE, (full, label: string, rawAttrs?: string) => {
    const attrs = (rawAttrs ?? '').trim()
    if (/\bid=/.test(attrs)) return full

    const keyMatch = KEY_ATTR_RE.exec(attrs)
    let wkey: string
    let rest: string
    if (keyMatch) {
      wkey = (keyMatch[1] || keyMatch[2] || keyMatch[3] || '').trim()
      rest = attrs.replace(KEY_ATTR_RE, '').trim()
    } else {
      wkey = label.trim()
      rest = attrs
    }

    const wid = wordIdByKey.get(wkey) ?? wordIdByKey.get(wkey.toLowerCase())
    if (!wid) return full

    const newAttrs = `id="${wid}"${rest ? ` ${rest}` : ''}`
    return `:word[${label}]{${newAttrs}}`
  })
}

function parseFormula(
  formula: string,
  wordIdByKey: Map<string, string>
): FormulaToken[] {
  const tokens: FormulaToken[] = []
  for (const tok of formula.split(/\s+/)) {
    if (!tok) continue
    if (tok === '$D') {
      tokens.push({ type: 'special', value: 'dash' })
    } else if (tok === '$S') {
      tokens.push({ type: 'special', value: 'space' })
    } else if (tok === '$N') {
      tokens.push({ type: 'special', value: 'newline' })
    } else {
      const wid = wordIdByKey.get(tok) ?? wordIdByKey.get(tok.toLowerCase())
      if (wid) {
        tokens.push({ type: 'word', word_id: wid })
      } else {
        tokens.push({ type: 'literal', text: tok })
      }
    }
  }
  return tokens
}

function buildLocalSnapshot(): LexiconSnapshot {
  // 1. Sound features
  const sfRows = parsePsv(getPsvByRelPath('01-sound-features.psv'))
  const sfIdByName = new Map(sfRows.map((r) => [r.name, `sf:${r.name}`]))
  const sound_features: Tables<'sound_features'>[] = sfRows
    .map((r) => ({
      id: sfIdByName.get(r.name)!,
      name: r.name,
      description: r.description ?? '',
      opposite_feature_id: r.opposite ? sfIdByName.get(r.opposite) ?? null : null,
      created_at: EPOCH,
      updated_at: EPOCH,
    }))
    .sort((a, b) => a.name.localeCompare(b.name))

  // 2. Phonemes & phoneme_sound_features
  const phRows = parsePsv(getPsvByRelPath('02-phonemes.psv'))
  const phIdByKey = new Map(
    phRows.map((r) => [`${r.position}:${r.character}`, `ph:${r.position}:${r.character}`])
  )
  const phonemes: Tables<'phonemes'>[] = []
  const phoneme_sound_features: Tables<'phoneme_sound_features'>[] = []
  for (const r of phRows) {
    const pos = r.position as Enums<'enum_phoneme_position'>
    const id = phIdByKey.get(`${pos}:${r.character}`)!
    const compId = phIdByKey.get(`${pos}:${r.complement}`) ?? id
    phonemes.push({
      id,
      position: pos,
      character: r.character,
      stroke_segments: (r.stroke_segments ?? '')
        .split('-')
        .map((s) => s.trim())
        .filter(Boolean),
      complement_phoneme_id: compId,
      created_at: EPOCH,
      updated_at: EPOCH,
    })
    for (const feat of (r.sound_features ?? '').split(',')) {
      const f = feat.trim()
      const sfId = sfIdByName.get(f)
      if (sfId) {
        phoneme_sound_features.push({
          phoneme_id: id,
          sound_feature_id: sfId,
          created_at: EPOCH,
          updated_at: EPOCH,
        })
      }
    }
  }
  const posRank: Record<string, number> = { onset: 0, vowel: 1, coda: 2 }
  phonemes.sort(
    (a, b) =>
      (posRank[a.position] ?? 9) - (posRank[b.position] ?? 9) ||
      a.character.localeCompare(b.character)
  )

  // Pre-scan words across app/data/words/*.psv (sorted by filename)
  const wordFilePaths = Object.keys(rawPsvFiles)
    .filter((k) => k.includes('/data/words/'))
    .sort()
  const rawWordEntries: { wkey: string; row: Record<string, string> }[] = []
  const wordIdByKey = new Map<string, string>()
  for (const wp of wordFilePaths) {
    for (const row of parsePsv(rawPsvFiles[wp])) {
      const sp = (row.spelling ?? '').trim().toLowerCase()
      const wkey = (row.key ?? '').trim() || sp
      if (!wkey) continue
      const wid = `word:${wkey}`
      wordIdByKey.set(wkey, wid)
      rawWordEntries.push({ wkey, row })
    }
  }

  // 3. Categories
  const catRows = parsePsv(getPsvByRelPath('03-categories.psv'))
  const catIdBySlug = new Map(catRows.map((r) => [r.slug, `cat:${r.slug}`]))
  const perTypeOrder = new Map<string, number>()
  const categories: Tables<'categories'>[] = catRows.map((r) => {
    const type = r.type as Enums<'enum_category_type'>
    const order = (perTypeOrder.get(type) ?? 0) + 1
    perTypeOrder.set(type, order)
    return {
      id: catIdBySlug.get(r.slug)!,
      slug: r.slug,
      name: r.name,
      type,
      shape: r.shape as Enums<'enum_syllable_shape'>,
      sort_order: order,
      description: r.description ?? '',
      expanded_md: resolveMdDirectives(
        getMdByRelPath(`categories/${r.slug}.md`),
        wordIdByKey
      ),
      created_at: EPOCH,
      updated_at: EPOCH,
    }
  })
  const typeRank: Record<string, number> = { function: 0, content: 1 }
  categories.sort(
    (a, b) =>
      (typeRank[a.type] ?? 99) - (typeRank[b.type] ?? 99) ||
      a.sort_order - b.sort_order ||
      a.name.localeCompare(b.name)
  )
  const catRank = new Map(categories.map((c, idx) => [c.id, idx]))

  // 4. Words & word_sound_features
  const words: Tables<'words'>[] = []
  const word_sound_features: Tables<'word_sound_features'>[] = []
  const perCatWordOrder = new Map<string, number>()
  for (const { wkey, row } of rawWordEntries) {
    const cid = catIdBySlug.get(row.category)
    if (!cid) continue
    const wid = wordIdByKey.get(wkey)!
    const order = (perCatWordOrder.get(cid) ?? 0) + 1
    perCatWordOrder.set(cid, order)
    const spelling = (row.spelling ?? '').trim().toLowerCase() || null
    const definition = (row.definitions ?? '')
      .split(';')
      .map((d) => d.trim())
      .filter(Boolean)
    const derivRaw = (row.derivation ?? '').trim()
    const derivation = derivRaw ? parseFormula(derivRaw, wordIdByKey) : null
    words.push({
      id: wid,
      category_id: cid,
      spelling,
      definition,
      expanded_md: resolveMdDirectives(
        getMdByRelPath(`words/${wkey}.md`),
        wordIdByKey
      ),
      origins: row.origins ?? '',
      derivation: derivation as Tables<'words'>['derivation'],
      sort_order: order,
      created_at: EPOCH,
      updated_at: EPOCH,
    })
    for (const feat of (row.sound_features ?? '').split(',')) {
      const f = feat.trim()
      const sfId = sfIdByName.get(f)
      if (sfId) {
        word_sound_features.push({
          word_id: wid,
          sound_feature_id: sfId,
          created_at: EPOCH,
          updated_at: EPOCH,
        })
      }
    }
  }
  words.sort(
    (a, b) =>
      (catRank.get(a.category_id) ?? 999) - (catRank.get(b.category_id) ?? 999) ||
      a.sort_order - b.sort_order ||
      (a.spelling ?? '').localeCompare(b.spelling ?? '')
  )

  // 5. Groups
  const groupRows = parsePsv(getPsvByRelPath('04-groups.psv'))
  const groupIdBySlug = new Map(groupRows.map((r) => [r.slug, `grp:${r.slug}`]))
  const perCatGroupOrder = new Map<string, number>()
  const groups: Tables<'groups'>[] = []
  for (const r of groupRows) {
    const cid = catIdBySlug.get(r.category)
    if (!cid) continue
    const order = (perCatGroupOrder.get(cid) ?? 0) + 1
    perCatGroupOrder.set(cid, order)
    groups.push({
      id: groupIdBySlug.get(r.slug)!,
      category_id: cid,
      slug: r.slug,
      name: r.name,
      description: r.description ?? '',
      expanded_md: resolveMdDirectives(
        getMdByRelPath(`groups/${r.slug}.md`),
        wordIdByKey
      ),
      sort_order: order,
      created_at: EPOCH,
      updated_at: EPOCH,
    })
  }
  groups.sort(
    (a, b) =>
      (catRank.get(a.category_id) ?? 999) - (catRank.get(b.category_id) ?? 999) ||
      a.sort_order - b.sort_order ||
      a.name.localeCompare(b.name)
  )

  // 6. Word groups
  const word_groups: Tables<'word_groups'>[] = []
  for (const r of parsePsv(getPsvByRelPath('bridge-tables/word-groups.psv'))) {
    const wid = wordIdByKey.get(r.word)
    const gid = groupIdBySlug.get(r.group)
    if (wid && gid) {
      word_groups.push({
        word_id: wid,
        group_id: gid,
        created_at: EPOCH,
        updated_at: EPOCH,
      })
    }
  }

  // 7. Relation types
  const rtRows = parsePsv(getPsvByRelPath('05-relation-types.psv'))
  const rtIdBySlug = new Map(rtRows.map((r) => [r.slug, `rt:${r.slug}`]))
  const relation_types: Tables<'relation_types'>[] = rtRows.map((r) => ({
    id: rtIdBySlug.get(r.slug)!,
    slug: r.slug,
    name: r.name,
    forward_label: r.forward_label,
    reverse_label: r.reverse_label,
    is_symmetric: r.is_symmetric.toLowerCase() === 'true',
    is_one_to_one: r.is_one_to_one.toLowerCase() === 'true',
    spelling_rule: (r.spelling_rule || 'none') as Enums<'enum_spelling_rule'>,
    description: r.description ?? '',
    created_at: EPOCH,
    updated_at: EPOCH,
  }))

  // 8. Word relations
  const word_relations: Tables<'word_relations'>[] = []
  let relIdx = 0
  for (const r of parsePsv(getPsvByRelPath('bridge-tables/word-relations.psv'))) {
    const srcId = wordIdByKey.get(r.source)
    const tgtId = wordIdByKey.get(r.target)
    const rtId = rtIdBySlug.get(r.relation_type)
    if (srcId && tgtId && rtId) {
      word_relations.push({
        id: `rel:${++relIdx}`,
        source_word_id: srcId,
        target_word_id: tgtId,
        relation_type_id: rtId,
        created_at: EPOCH,
        updated_at: EPOCH,
      })
    }
  }

  // 9. Examples
  const exRows = parsePsv(getPsvByRelPath('06-examples.psv'))
  const exIdByKey = new Map(exRows.map((r) => [r.key, `ex:${r.key}`]))
  const examples: Tables<'examples'>[] = exRows.map((r, idx) => ({
    id: exIdByKey.get(r.key)!,
    formula_tokens: (r.formula ? parseFormula(r.formula, wordIdByKey) : []) as Tables<'examples'>['formula_tokens'],
    english: r.english ?? '',
    tokipona: r.tokipona ?? '',
    ithkuil: r.ithkuil ?? '',
    sort_order: idx + 1,
    created_at: EPOCH,
    updated_at: EPOCH,
  }))

  // 10. Example groups
  const example_groups: Tables<'example_groups'>[] = []
  for (const r of parsePsv(getPsvByRelPath('bridge-tables/example-groups.psv'))) {
    const eid = exIdByKey.get(r.example)
    const gid = groupIdBySlug.get(r.group)
    if (eid && gid) {
      example_groups.push({
        example_id: eid,
        group_id: gid,
        created_at: EPOCH,
        updated_at: EPOCH,
      })
    }
  }

  // 11. Word examples
  const word_examples: Tables<'word_examples'>[] = []
  let weIdx = 0
  for (const r of parsePsv(getPsvByRelPath('bridge-tables/word-examples.psv'))) {
    const eid = exIdByKey.get(r.example)
    const wid = wordIdByKey.get(r.word)
    if (eid && wid) {
      word_examples.push({
        id: `we:${++weIdx}`,
        word_id: wid,
        example_id: eid,
        highlight: r.highlight ?? '',
        created_at: EPOCH,
        updated_at: EPOCH,
      })
    }
  }

  // 12. Pages
  const pageRows = parsePsv(getPsvByRelPath('07-pages.psv'))
  const pages: Tables<'pages'>[] = pageRows.map((r, idx) => ({
    id: `page:${r.slug}`,
    slug: r.slug,
    title: r.title,
    body_md: resolveMdDirectives(
      getMdByRelPath(`pages/${r.slug}.md`),
      wordIdByKey
    ),
    sort_order: idx + 1,
    created_at: EPOCH,
    updated_at: EPOCH,
  }))

  return {
    phonemes,
    sound_features,
    word_sound_features,
    phoneme_sound_features,
    categories,
    groups,
    word_groups,
    words,
    relation_types,
    word_relations,
    examples,
    word_examples,
    example_groups,
    pages,
  }
}

let cachedSnapshot: LexiconSnapshot | null = null

export function getLocalLexiconSnapshot(): LexiconSnapshot {
  if (!cachedSnapshot) {
    cachedSnapshot = buildLocalSnapshot()
  }
  return cachedSnapshot
}
