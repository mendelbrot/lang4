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

/**
 * Shared plain-text export formatter used by both the /export page
 * and `npm run export:lang` (writing app/export/data.txt).
 *
 * Mixed format:
 * - PSV for structured table rows (deterministic sort order, no timestamps)
 * - Raw Markdown sections for multi-line markdown fields
 */
export function formatLanguageExport(snapshot: LexiconSnapshot): string {
  const categoriesById = new Map(snapshot.categories.map((c) => [c.id, c]))
  const groupsById = new Map(snapshot.groups.map((g) => [g.id, g]))
  const wordsById = new Map(snapshot.words.map((w) => [w.id, w]))
  const relTypesById = new Map(snapshot.relation_types.map((rt) => [rt.id, rt]))
  const phonemesById = new Map(snapshot.phonemes.map((p) => [p.id, p]))

  const out: string[] = ['# zirkekpemim data export', '']

  // 1. Phonemes
  out.push(sectionHeader('table: phonemes'))
  out.push('position|character|stroke_segments|complement|sound_features')
  const posRank: Record<string, number> = { onset: 0, vowel: 1, coda: 2 }
  const sortedPhonemes = [...snapshot.phonemes].sort(
    (a, b) => posRank[a.position] - posRank[b.position] || a.character.localeCompare(b.character)
  )
  for (const p of sortedPhonemes) {
    const comp = phonemesById.get(p.complement_phoneme_id)?.character ?? ''
    out.push(
      [
        p.position,
        escPsv(p.character),
        escPsv(p.stroke_segments.join('-')),
        escPsv(comp),
        escPsv(p.sound_features.join(',')),
      ].join('|')
    )
  }
  out.push('')

  // 2. Categories + description_md
  out.push(sectionHeader('table: categories'))
  out.push('id|slug|name|shape|sort_order')
  const sortedCats = [...snapshot.categories].sort(
    (a, b) => a.sort_order - b.sort_order || a.slug.localeCompare(b.slug)
  )
  for (const c of sortedCats) {
    out.push([c.id, escPsv(c.slug), escPsv(c.name), c.shape, String(c.sort_order)].join('|'))
  }
  const catMds = sortedCats.filter((c) => c.description_md.trim())
  if (catMds.length > 0) {
    out.push('', '### markdown: categories.description_md')
    for (const c of catMds) {
      out.push(mdEntry(`category: ${c.slug} (${c.id})`, c.description_md))
    }
  }
  out.push('')

  // 3. Groups + description_md
  out.push(sectionHeader('table: groups'))
  out.push('id|category|slug|name|sort_order')
  const sortedGroups = [...snapshot.groups].sort(
    (a, b) => a.sort_order - b.sort_order || a.slug.localeCompare(b.slug)
  )
  for (const g of sortedGroups) {
    const catSlug = categoriesById.get(g.category_id)?.slug ?? g.category_id
    out.push([g.id, escPsv(catSlug), escPsv(g.slug), escPsv(g.name), String(g.sort_order)].join('|'))
  }
  const groupMds = sortedGroups.filter((g) => g.description_md.trim())
  if (groupMds.length > 0) {
    out.push('', '### markdown: groups.description_md')
    for (const g of groupMds) {
      out.push(mdEntry(`group: ${g.slug} (${g.id})`, g.description_md))
    }
  }
  out.push('')

  // 4. Words + expanded_md
  out.push(sectionHeader('table: words'))
  out.push('id|category|spelling|definition|origins|derivation|sound_tags|sort_order')
  const catOrder = new Map(sortedCats.map((c, i) => [c.id, i]))
  const sortedWords = [...snapshot.words].sort(
    (a, b) =>
      (catOrder.get(a.category_id) ?? 999) - (catOrder.get(b.category_id) ?? 999) ||
      a.sort_order - b.sort_order ||
      (a.spelling ?? '').localeCompare(b.spelling ?? '') ||
      a.id.localeCompare(b.id)
  )
  for (const w of sortedWords) {
    const catSlug = categoriesById.get(w.category_id)?.slug ?? w.category_id
    const derivTokens = parseFormulaTokens(w.derivation)
    const derivText =
      derivTokens.length > 0
        ? renderRomanizedFormula(derivTokens, wordsById, categoriesById)
        : ''
    out.push(
      [
        w.id,
        escPsv(catSlug),
        escPsv(w.spelling),
        escPsv(w.definition.join('; ')),
        escPsv(w.origins),
        escPsv(derivText),
        escPsv(w.sound_tags.join(',')),
        String(w.sort_order),
      ].join('|')
    )
  }
  const wordMds = sortedWords.filter((w) => w.expanded_md.trim())
  if (wordMds.length > 0) {
    out.push('', '### markdown: words.expanded_md')
    for (const w of wordMds) {
      const label = w.spelling || w.definition[0] || w.id
      out.push(mdEntry(`word: ${label} (${w.id})`, w.expanded_md))
    }
  }
  out.push('')

  // 5. Word Groups
  out.push(sectionHeader('table: word_groups'))
  out.push('word_spelling|word_id|group_slug')
  const sortedWordGroups = [...snapshot.word_groups].sort((a, b) => {
    const ga = groupsById.get(a.group_id)?.slug ?? a.group_id
    const gb = groupsById.get(b.group_id)?.slug ?? b.group_id
    const wa = wordsById.get(a.word_id)?.spelling ?? a.word_id
    const wb = wordsById.get(b.word_id)?.spelling ?? b.word_id
    return ga.localeCompare(gb) || wa.localeCompare(wb)
  })
  for (const wg of sortedWordGroups) {
    const w = wordsById.get(wg.word_id)
    const g = groupsById.get(wg.group_id)
    out.push([escPsv(w?.spelling ?? w?.definition[0] ?? ''), wg.word_id, escPsv(g?.slug ?? wg.group_id)].join('|'))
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
  out.push('source_spelling|source_id|relation_type|target_spelling|target_id')
  const sortedRels = [...snapshot.word_relations].sort((a, b) => {
    const ta = relTypesById.get(a.relation_type_id)?.slug ?? a.relation_type_id
    const tb = relTypesById.get(b.relation_type_id)?.slug ?? b.relation_type_id
    const sa = wordsById.get(a.source_word_id)?.spelling ?? a.source_word_id
    const sb = wordsById.get(b.source_word_id)?.spelling ?? b.source_word_id
    return ta.localeCompare(tb) || sa.localeCompare(sb) || a.target_word_id.localeCompare(b.target_word_id)
  })
  for (const r of sortedRels) {
    const src = wordsById.get(r.source_word_id)
    const tgt = wordsById.get(r.target_word_id)
    const rt = relTypesById.get(r.relation_type_id)
    out.push(
      [
        escPsv(src?.spelling ?? src?.definition[0] ?? ''),
        r.source_word_id,
        escPsv(rt?.slug ?? r.relation_type_id),
        escPsv(tgt?.spelling ?? tgt?.definition[0] ?? ''),
        r.target_word_id,
      ].join('|')
    )
  }
  out.push('')

  // 8. Examples
  out.push(sectionHeader('table: examples'))
  out.push('id|zirkekpemim|english|tokipona|ithkuil')
  const sortedExamples = [...snapshot.examples].sort((a, b) => a.id.localeCompare(b.id))
  for (const ex of sortedExamples) {
    const tokens = parseFormulaTokens(ex.formula_tokens)
    const romanized = renderRomanizedFormula(tokens, wordsById, categoriesById)
    out.push(
      [
        ex.id,
        escPsv(romanized),
        escPsv(ex.english),
        escPsv(ex.tokipona),
        escPsv(ex.ithkuil),
      ].join('|')
    )
  }
  out.push('')

  // 9. Word Examples
  out.push(sectionHeader('table: word_examples'))
  out.push('word_spelling|word_id|example_id|highlight')
  const sortedWE = [...snapshot.word_examples].sort(
    (a, b) => a.example_id.localeCompare(b.example_id) || a.word_id.localeCompare(b.word_id)
  )
  for (const we of sortedWE) {
    const w = wordsById.get(we.word_id)
    out.push(
      [
        escPsv(w?.spelling ?? w?.definition[0] ?? ''),
        we.word_id,
        we.example_id,
        escPsv(we.highlight),
      ].join('|')
    )
  }
  out.push('')

  // 10. Pages + body_md
  out.push(sectionHeader('table: pages'))
  out.push('id|slug|title|sort_order')
  const sortedPages = [...snapshot.pages].sort(
    (a, b) => a.sort_order - b.sort_order || a.slug.localeCompare(b.slug)
  )
  for (const pg of sortedPages) {
    out.push([pg.id, escPsv(pg.slug), escPsv(pg.title), String(pg.sort_order)].join('|'))
  }
  const pageMds = sortedPages.filter((p) => p.body_md.trim())
  if (pageMds.length > 0) {
    out.push('', '### markdown: pages.body_md')
    for (const pg of pageMds) {
      out.push(mdEntry(`page: ${pg.slug} (${pg.id})`, pg.body_md))
    }
  }

  return out.join('\n').trimEnd() + '\n'
}
