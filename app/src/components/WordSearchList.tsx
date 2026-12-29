import { useMemo, useState } from 'react'
import { Link } from 'react-router'
import { X } from 'lucide-react'
import { useLexicon } from '../lib/lexicon'
import { wordUrl } from '../lib/wordUrl'
import type { Tables } from '../lib/database.types'
import { Glyph } from './Glyph'

interface WordSearchListProps {
  excludeWordId?: string
  onSelectWord?: (word: Tables<'words'>) => void
  autoFocusSpelling?: boolean
}

export function WordSearchList({
  excludeWordId,
  onSelectWord,
  autoFocusSpelling = false,
}: WordSearchListProps) {
  const { snapshot, loading, error } = useLexicon()
  const [spellingQuery, setSpellingQuery] = useState('')
  const [definitionQuery, setDefinitionQuery] = useState('')

  const filteredWords = useMemo(() => {
    const words = snapshot?.words ?? []
    const sp = spellingQuery.trim().toLowerCase()
    const def = definitionQuery.trim().toLowerCase()
    return words.filter((w) => {
      if (excludeWordId && w.id === excludeWordId) return false
      if (sp) {
        const spelling = (w.spelling ?? '').toLowerCase()
        if (!spelling.includes(sp)) return false
      }
      if (def) {
        const joined = w.definition.join(' ').toLowerCase()
        if (!joined.includes(def)) return false
      }
      return true
    })
  }, [snapshot, excludeWordId, spellingQuery, definitionQuery])

  return (
    <div className="flex flex-1 min-h-0 flex-col">
      {/* Stationary dual search inputs outside the scroll area */}
      <div className="shrink-0 pb-3 border-b border-fg">
        <div className="grid grid-cols-[140px_1fr] gap-3">
          <div className="flex items-center rounded-[6px] border border-fg bg-bg overflow-hidden">
            <input
              type="text"
              autoFocus={autoFocusSpelling}
              value={spellingQuery}
              onChange={(e) => setSpellingQuery(e.target.value)}
              aria-label="search by spelling"
              className="w-full min-w-0 bg-bg px-2.5 py-2 text-sm text-fg focus:outline-none"
            />
            {spellingQuery && (
              <button
                type="button"
                onClick={() => setSpellingQuery('')}
                aria-label="clear spelling search"
                className="inline-flex h-full shrink-0 items-center justify-center px-2 cursor-pointer icon-btn"
              >
                <X className="h-4 w-4" />
              </button>
            )}
          </div>

          <div className="flex items-center rounded-[6px] border border-fg bg-bg overflow-hidden">
            <input
              type="text"
              value={definitionQuery}
              onChange={(e) => setDefinitionQuery(e.target.value)}
              aria-label="search by definition"
              className="w-full min-w-0 bg-bg px-2.5 py-2 text-sm text-fg focus:outline-none"
            />
            {definitionQuery && (
              <button
                type="button"
                onClick={() => setDefinitionQuery('')}
                aria-label="clear definition search"
                className="inline-flex h-full shrink-0 items-center justify-center px-2 cursor-pointer icon-btn"
              >
                <X className="h-4 w-4" />
              </button>
            )}
          </div>
        </div>
      </div>

      {error && (
        <div className="mt-3 rounded-[6px] border border-error p-3 text-sm text-error">
          {error}
        </div>
      )}

      {/* Scrollable word list: glyph + spelling left, definition right */}
      <div className="flex-1 min-h-0 overflow-y-auto pb-24">
        <ul className="m-0 p-0 list-none">
          {filteredWords.map((w) => {
            const rowContent = (
              <>
                <span className="flex items-center gap-2.5 min-w-0">
                  {w.spelling ? (
                    <Glyph spelling={w.spelling} className="w-8 h-8" />
                  ) : (
                    <span className="inline-block w-8 h-8 shrink-0" />
                  )}
                  <span className="font-mono font-bold truncate">
                    {w.spelling ?? ''}
                  </span>
                </span>
                <span className="text-sm leading-snug">
                  {w.definition.join(', ')}
                </span>
              </>
            )

            return (
              <li key={w.id} className="border-b border-fg">
                {onSelectWord ? (
                  <button
                    type="button"
                    onClick={() => onSelectWord(w)}
                    className="grid w-full grid-cols-[140px_1fr] items-center gap-3 px-2 py-2.5 text-left cursor-pointer surface-hover"
                  >
                    {rowContent}
                  </button>
                ) : (
                  <Link
                    to={wordUrl(w)}
                    className="grid grid-cols-[140px_1fr] items-center gap-3 px-2 py-2.5 surface-hover"
                  >
                    {rowContent}
                  </Link>
                )}
              </li>
            )
          })}
          {!loading && filteredWords.length === 0 && (
            <li className="py-8 text-center text-sm text-fg-muted">
              no matching words
            </li>
          )}
        </ul>
      </div>
    </div>
  )
}
