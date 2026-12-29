import type { Tables } from './database.types'

/**
 * Canonical URL for a word: uses its spelling when coined (e.g. /explore/word/es),
 * falling back to its UUID while uncoined (spelling === null).
 */
export function wordUrl(word: Pick<Tables<'words'>, 'id' | 'spelling'>): string {
  return `/explore/word/${encodeURIComponent(word.spelling || word.id)}`
}
