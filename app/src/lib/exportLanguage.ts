import type { LexiconSnapshot } from './lexicon'
import { parseFormulaTokens, renderRomanizedFormula } from './tokens'

function escPsv(val: string | null | undefined): string {
  if (!val) return ''
  return val.replace(/\|/g, '\\|').replace(/\r?\n/g, '\\n')
}

function sectionHeader(title: string): string {
  const rule = '='.repeat(80)
  return `${rule}\n## ${title}\n${rule}`
}

function mdEntry(label: string, body: string): string {
  return `--- [${label}] ---\n${body.trim()}\n`
}

function wordLabel(w: { spelling: string | null; definition: string[] } | undefined): string {
  if (!w) return ''
  return w.spelling || w.definition[0] || ''
}

/**
 * Shared plain-text export formatter used by both the /export page
 * and `npm run export:lang` (writing app/export/data.txt).
 *
 * Mixed format:
 * - Stats summary (total, by category type, by category)
 * - PSV for structured table rows (no UUIDs, deterministic sort order)
 * - Raw Markdown sections referenced by row name (UUIDs inside markdown directives kept)
 */
export function formatLanguageExport(snapshot: LexiconSnapshot): string {
  const categoriesById = new Map(snapshot.categories.map((c) => [c.id, c]))
  const groupsById = new Map(snapshot.groups.map((g) => [g.id, g]))
  const wordsById = new Map(snapshot.words.map((w) => [w.id, w]))
  const relTypesById = new Map(snapshot.relation_types.map((rt) => [rt.id, rt]))
  const phonemesById = new Map(snapshot.phonemes.map((p) => [p.id, p]))
  const soundFeaturesById = new Map(snapshot.sound_features.map((sf) => [sf.id, sf]))
  const featureNamesByPhonemeId = new Map<string, string[]>()
  const phonemeCharsByFeatureId = new Map<string, Set<string>>()
  for (const psf of snapshot.phoneme_sound_features) {
    const name = soundFeaturesById.get(psf.sound_feature_id)?.name
    if (name) {
      const list = featureNamesByPhonemeId.get(psf.phoneme_id) ?? []
      list.push(name)
      featureNamesByPhonemeId.set(psf.phoneme_id, list)
    }
    const ch = phonemesById.get(psf.phoneme_id)?.character
    if (ch) {
      let chars = phonemeCharsByFeatureId.get(psf.sound_feature_id)
      if (!chars) {
        chars = new Set()
        phonemeCharsByFeatureId.set(psf.sound_feature_id, chars)
      }
      chars.add(ch)
    }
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

  const out: string[] = ['# zirkekpemim data export', '']

  // 0. Stats
  out.push(sectionHeader('stats'))
  const countByCategoryId = new Map<string, number>()
  const countByType = new Map<string, number>([
    ['function', 0],
    ['content', 0],
  ])
  for (const w of snapshot.words) {
    countByCategoryId.set(w.category_id, (countByCategoryId.get(w.category_id) ?? 0) + 1)
    const cat = categoriesById.get(w.category_id)
    if (cat) {
      countByType.set(cat.type, (countByType.get(cat.type) ?? 0) + 1)
    }
  }
  out.push(`total_words: ${snapshot.words.length}`)
  out.push('')
  out.push('### by category type')
  out.push('type|words')
  out.push(`function|${countByType.get('function') ?? 0}`)
  out.push(`content|${countByType.get('content') ?? 0}`)
  out.push('')
  out.push('### by category')
  out.push('category|type|words')
  for (const c of sortedCats) {
    out.push([escPsv(c.name), c.type, String(countByCategoryId.get(c.id) ?? 0)].join('|'))
  }
  out.push('')

  // 0.5 Sound Features
  out.push(sectionHeader('table: sound_features'))
  out.push('name|opposite|phonemes|description')
  const sortedSF = [...snapshot.sound_features].sort((a, b) => a.name.localeCompare(b.name))
  for (const sf of sortedSF) {
    const opp = sf.opposite_feature_id ? soundFeaturesById.get(sf.opposite_feature_id)?.name ?? '' : ''
    const chars = Array.from(phonemeCharsByFeatureId.get(sf.id) ?? []).sort().join(',')
    out.push([escPsv(sf.name), escPsv(opp), escPsv(chars), escPsv(sf.description)].join('|'))
  }
  out.push('')

  // 1. Phonemes
  out.push(sectionHeader('table: phonemes'))
  out.push('position|character|stroke_segments|complement|sound_features')
  const posRank: Record<string, number> = { onset: 0, vowel: 1, coda: 2 }
  const sortedPhonemes = [...snapshot.phonemes].sort(
    (a, b) => posRank[a.position] - posRank[b.position] || a.character.localeCompare(b.character)
  )
  for (const p of sortedPhonemes) {
    const comp = phonemesById.get(p.complement_phoneme_id)?.character ?? ''
    const pFeats = (featureNamesByPhonemeId.get(p.id) ?? []).sort()
    out.push(
      [
        p.position,
        escPsv(p.character),
        escPsv(p.stroke_segments.join('-')),
        escPsv(comp),
        escPsv(pFeats.join(',')),
      ].join('|')
    )
  }
  out.push('')

  // 2. Categories + expanded_md
  out.push(sectionHeader('table: categories'))
  out.push('slug|name|type|shape|sort_order|description')
  for (const c of sortedCats) {
    out.push(
      [
        escPsv(c.slug),
        escPsv(c.name),
        c.type,
        c.shape,
        String(c.sort_order),
        escPsv(c.description),
      ].join('|')
    )
  }
  const catMds = sortedCats.filter((c) => c.expanded_md.trim())
  if (catMds.length > 0) {
    out.push('', '### markdown: categories.expanded_md')
    for (const c of catMds) {
      out.push(mdEntry(`category: ${c.name}`, c.expanded_md))
    }
  }
  out.push('')

  // 3. Groups + expanded_md
  out.push(sectionHeader('table: groups'))
  out.push('category|slug|name|sort_order|description')
  const sortedGroups = [...snapshot.groups].sort(
    (a, b) =>
      (catOrder.get(a.category_id) ?? 999) - (catOrder.get(b.category_id) ?? 999) ||
      a.sort_order - b.sort_order ||
      a.slug.localeCompare(b.slug)
  )
  for (const g of sortedGroups) {
    const catName = categoriesById.get(g.category_id)?.name ?? ''
    out.push(
      [
        escPsv(catName),
        escPsv(g.slug),
        escPsv(g.name),
        String(g.sort_order),
        escPsv(g.description),
      ].join('|')
    )
  }
  const groupMds = sortedGroups.filter((g) => g.expanded_md.trim())
  if (groupMds.length > 0) {
    out.push('', '### markdown: groups.expanded_md')
    for (const g of groupMds) {
      out.push(mdEntry(`group: ${g.name}`, g.expanded_md))
    }
  }
  out.push('')

  // 4. Words + expanded_md
  out.push(sectionHeader('table: words'))
  out.push('category|spelling|definition|origins|derivation|sound_tags|sort_order')
  const sortedWords = [...snapshot.words].sort(
    (a, b) =>
      (catOrder.get(a.category_id) ?? 999) - (catOrder.get(b.category_id) ?? 999) ||
      a.sort_order - b.sort_order ||
      (a.spelling ?? '').localeCompare(b.spelling ?? '') ||
      a.id.localeCompare(b.id)
  )
  for (const w of sortedWords) {
    const catName = categoriesById.get(w.category_id)?.name ?? ''
    const derivTokens = parseFormulaTokens(w.derivation)
    const derivText =
      derivTokens.length > 0
        ? renderRomanizedFormula(derivTokens, wordsById, categoriesById)
        : ''
    out.push(
      [
        escPsv(catName),
        escPsv(w.spelling),
        escPsv(w.definition.join('; ')),
        escPsv(w.origins),
        escPsv(derivText),
        escPsv((featureNamesByWordId.get(w.id) ?? []).sort().join(',')),
        String(w.sort_order),
      ].join('|')
    )
  }
  const wordMds = sortedWords.filter((w) => w.expanded_md.trim())
  if (wordMds.length > 0) {
    out.push('', '### markdown: words.expanded_md')
    for (const w of wordMds) {
      out.push(mdEntry(`word: ${wordLabel(w)}`, w.expanded_md))
    }
  }
  out.push('')

  // 5. Word Groups
  out.push(sectionHeader('table: word_groups'))
  out.push('word|group')
  const sortedWordGroups = [...snapshot.word_groups].sort((a, b) => {
    const ga = groupsById.get(a.group_id)?.name ?? ''
    const gb = groupsById.get(b.group_id)?.name ?? ''
    const wa = wordLabel(wordsById.get(a.word_id))
    const wb = wordLabel(wordsById.get(b.word_id))
    return ga.localeCompare(gb) || wa.localeCompare(wb)
  })
  for (const wg of sortedWordGroups) {
    const w = wordsById.get(wg.word_id)
    const g = groupsById.get(wg.group_id)
    out.push([escPsv(wordLabel(w)), escPsv(g?.name ?? '')].join('|'))
  }
  out.push('')

  // 6. Relation Types
  out.push(sectionHeader('table: relation_types'))
  out.push('slug|name|forward_label|reverse_label|is_symmetric|is_one_to_one|spelling_rule|description')
  const sortedRelTypes = [...snapshot.relation_types].sort((a, b) => a.slug.localeCompare(b.slug))
  for (const rt of sortedRelTypes) {
    out.push(
      [
        escPsv(rt.slug),
        escPsv(rt.name),
        escPsv(rt.forward_label),
        escPsv(rt.reverse_label),
        String(rt.is_symmetric),
        String(rt.is_one_to_one),
        rt.spelling_rule,
        escPsv(rt.description),
      ].join('|')
    )
  }
  out.push('')

  // 7. Word Relations
  out.push(sectionHeader('table: word_relations'))
  out.push('source|relation_type|target')
  const sortedRels = [...snapshot.word_relations].sort((a, b) => {
    const ta = relTypesById.get(a.relation_type_id)?.slug ?? ''
    const tb = relTypesById.get(b.relation_type_id)?.slug ?? ''
    const sa = wordLabel(wordsById.get(a.source_word_id))
    const sb = wordLabel(wordsById.get(b.source_word_id))
    const xa = wordLabel(wordsById.get(a.target_word_id))
    const xb = wordLabel(wordsById.get(b.target_word_id))
    return ta.localeCompare(tb) || sa.localeCompare(sb) || xa.localeCompare(xb)
  })
  for (const r of sortedRels) {
    const src = wordsById.get(r.source_word_id)
    const tgt = wordsById.get(r.target_word_id)
    const rt = relTypesById.get(r.relation_type_id)
    out.push([escPsv(wordLabel(src)), escPsv(rt?.slug ?? ''), escPsv(wordLabel(tgt))].join('|'))
  }
  out.push('')

  // 8. Examples (ordered by sort_order, sequential export key e001, e002, ...)
  out.push(sectionHeader('table: examples'))
  out.push('key|zirkekpemim|english|tokipona|ithkuil|sort_order')
  const sortedExamples = [...snapshot.examples].sort(
    (a, b) => a.sort_order - b.sort_order || a.english.localeCompare(b.english) || a.id.localeCompare(b.id)
  )
  const exampleKeyById = new Map<string, string>()
  sortedExamples.forEach((ex, idx) => {
    const key = `e${String(idx + 1).padStart(3, '0')}`
    exampleKeyById.set(ex.id, key)
    const tokens = parseFormulaTokens(ex.formula_tokens)
    const romanized = renderRomanizedFormula(tokens, wordsById, categoriesById)
    out.push(
      [
        key,
        escPsv(romanized),
        escPsv(ex.english),
        escPsv(ex.tokipona),
        escPsv(ex.ithkuil),
        String(ex.sort_order),
      ].join('|')
    )
  })
  out.push('')

  // 9. Word Examples
  out.push(sectionHeader('table: word_examples'))
  out.push('word|example|highlight')
  const sortedWE = [...snapshot.word_examples].sort((a, b) => {
    const ea = exampleKeyById.get(a.example_id) ?? ''
    const eb = exampleKeyById.get(b.example_id) ?? ''
    const wa = wordLabel(wordsById.get(a.word_id))
    const wb = wordLabel(wordsById.get(b.word_id))
    return ea.localeCompare(eb) || wa.localeCompare(wb) || a.highlight.localeCompare(b.highlight)
  })
  for (const we of sortedWE) {
    const w = wordsById.get(we.word_id)
    const exKey = exampleKeyById.get(we.example_id) ?? ''
    out.push([escPsv(wordLabel(w)), exKey, escPsv(we.highlight)].join('|'))
  }
  out.push('')

  // 10. Example Groups
  out.push(sectionHeader('table: example_groups'))
  out.push('example|group')
  const sortedEG = [...snapshot.example_groups].sort((a, b) => {
    const ga = groupsById.get(a.group_id)?.name ?? ''
    const gb = groupsById.get(b.group_id)?.name ?? ''
    const ea = exampleKeyById.get(a.example_id) ?? ''
    const eb = exampleKeyById.get(b.example_id) ?? ''
    return ga.localeCompare(gb) || ea.localeCompare(eb)
  })
  for (const eg of sortedEG) {
    const exKey = exampleKeyById.get(eg.example_id) ?? ''
    const gName = groupsById.get(eg.group_id)?.name ?? ''
    out.push([exKey, escPsv(gName)].join('|'))
  }
  out.push('')

  // 10. Pages + body_md
  out.push(sectionHeader('table: pages'))
  out.push('slug|title|sort_order')
  const sortedPages = [...snapshot.pages].sort(
    (a, b) => a.sort_order - b.sort_order || a.slug.localeCompare(b.slug)
  )
  for (const pg of sortedPages) {
    out.push([escPsv(pg.slug), escPsv(pg.title), String(pg.sort_order)].join('|'))
  }
  const pageMds = sortedPages.filter((p) => p.body_md.trim())
  if (pageMds.length > 0) {
    out.push('', '### markdown: pages.body_md')
    for (const pg of pageMds) {
      out.push(mdEntry(`page: ${pg.title}`, pg.body_md))
    }
  }

  return out.join('\n').trimEnd() + '\n'
}
