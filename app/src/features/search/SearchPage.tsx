import { useMemo, useState } from 'react'
import { Link } from 'react-router'
import { useLexicon } from '../../lib/lexicon'
import { Glyph } from '../../components/Glyph'

export function SearchPage() {
  const { snapshot, loading, error } = useLexicon()
  const [spellingQuery, setSpellingQuery] = useState('')
  const [definitionQuery, setDefinitionQuery] = useState('')

  const filteredWords = useMemo(() => {
    const words = snapshot?.words ?? []
    const sp = spellingQuery.trim().toLowerCase()
    const def = definitionQuery.trim().toLowerCase()
    return words.filter((w) => {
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
  }, [snapshot, spellingQuery, definitionQuery])

  return (
    <div className="app-shell--search">
      {/* Stationary header + dual search inputs outside the scroll area */}
      <div className="shrink-0 pb-3 border-b border-fg">
        <div className="mb-3 flex items-center justify-between text-sm">
          <Link to="/">home</Link>
          <span className="opacity-75">
            {loading ? 'loading...' : `${filteredWords.length} words`}
          </span>
          <Link to="/explore">explore</Link>
        </div>

        <div className="grid grid-cols-2 gap-2">
          <input
            type="search"
            value={spellingQuery}
            onChange={(e) => setSpellingQuery(e.target.value)}
            placeholder="spelling..."
            aria-label="search by spelling"
            className="w-full rounded-[6px] border border-fg bg-bg px-3 py-2 text-sm text-fg placeholder:opacity-50 focus:outline-none"
          />
          <input
            type="search"
            value={definitionQuery}
            onChange={(e) => setDefinitionQuery(e.target.value)}
            placeholder="definition..."
            aria-label="search by definition"
            className="w-full rounded-[6px] border border-fg bg-bg px-3 py-2 text-sm text-fg placeholder:opacity-50 focus:outline-none"
          />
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
          {filteredWords.map((w) => (
            <li key={w.id} className="border-b border-fg">
              <Link
                to={`/explore/word/${w.id}`}
                className="grid grid-cols-[120px_1fr] items-center gap-3 px-2 py-2.5 no-underline invert-hover"
              >
                <span className="flex items-center gap-2.5 min-w-0">
                  {w.spelling ? (
                    <Glyph spelling={w.spelling} className="w-8 h-8" />
                  ) : (
                    <span className="inline-flex w-8 h-8 items-center justify-center rounded-[4px] border border-fg text-xs opacity-50">
                      —
                    </span>
                  )}
                  <span className="font-mono font-bold truncate">
                    {w.spelling ?? '—'}
                  </span>
                </span>
                <span className="text-sm leading-snug">
                  {w.definition.join(', ')}
                </span>
              </Link>
            </li>
          ))}
          {!loading && filteredWords.length === 0 && (
            <li className="py-8 text-center text-sm opacity-75">
              no matching words
            </li>
          )}
        </ul>
      </div>
    </div>
  )
}
