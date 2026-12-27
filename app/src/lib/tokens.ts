import type { Tables } from './database.types'

export type FormulaToken =
  | { type: 'word'; word_id: string }
  | { type: 'special'; value: 'dash' | 'space' | 'newline' }
  | { type: 'literal'; text: string }

export function parseFormulaTokens(raw: unknown): FormulaToken[] {
  if (!Array.isArray(raw)) return []
  const out: FormulaToken[] = []
  for (const item of raw) {
    if (!item || typeof item !== 'object') continue
    const rec = item as Record<string, unknown>
    if (rec.type === 'word' && typeof rec.word_id === 'string') {
      out.push({ type: 'word', word_id: rec.word_id })
    } else if (
      rec.type === 'special' &&
      (rec.value === 'dash' || rec.value === 'space' || rec.value === 'newline')
    ) {
      out.push({ type: 'special', value: rec.value })
    } else if (rec.type === 'literal' && typeof rec.text === 'string') {
      out.push({ type: 'literal', text: rec.text })
    }
  }
  return out
}

export function capitalize(s: string): string {
  return s ? s[0].toUpperCase() + s.slice(1).toLowerCase() : ''
}

/**
 * Render tagged formula tokens as romanized ZirKekPeMim text.
 * Rules: TitleCase each syllable; insert a space after VN-shaped (word-closing) words
 * unless followed by dash or newline.
 */
export function renderRomanizedFormula(
  tokens: FormulaToken[],
  wordsById: Map<string, Tables<'words'>>,
  categoriesById: Map<string, Tables<'categories'>>
): string {
  const parts: string[] = []
  for (let i = 0; i < tokens.length; i++) {
    const tok = tokens[i]
    const next = tokens[i + 1]
    if (tok.type === 'special') {
      if (tok.value === 'dash') {
        parts.push('.')
        if (next && !(next.type === 'special' && next.value === 'newline')) {
          parts.push(' ')
        }
      } else if (tok.value === 'space') {
        parts.push(' ')
      } else if (tok.value === 'newline') {
        parts.push('\n')
      }
      continue
    }
    if (tok.type === 'literal') {
      parts.push(tok.text)
      if (next && !(next.type === 'special' && (next.value === 'dash' || next.value === 'newline'))) {
        parts.push(' ')
      }
      continue
    }
    const word = wordsById.get(tok.word_id)
    const spelling = word?.spelling ?? '?'
    parts.push(capitalize(spelling))
    const cat = word ? categoriesById.get(word.category_id) : undefined
    if (
      cat?.shape === 'VN' &&
      next &&
      !(next.type === 'special' && (next.value === 'dash' || next.value === 'newline'))
    ) {
      parts.push(' ')
    }
  }
  return parts.join('').trim()
}
