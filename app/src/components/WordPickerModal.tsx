import { useMemo, useState } from 'react'
import { X } from 'lucide-react'
import { useLexicon } from '../lib/lexicon'
import type { Tables } from '../lib/database.types'
import { Glyph } from './Glyph'

interface WordPickerModalProps {
  title: string
  excludeWordId?: string
  onSelect: (word: Tables<'words'>) => void
  onClose: () => void
}

export function WordPickerModal({
  title,
  excludeWordId,
  onSelect,
  onClose,
}: WordPickerModalProps) {
  const { snapshot } = useLexicon()
  const [query, setQuery] = useState('')

  const matches = useMemo(() => {
    const words = snapshot?.words ?? []
    const q = query.trim().toLowerCase()
    return words
      .filter((w) => {
        if (w.id === excludeWordId) return false
        if (!q) return true
        const sp = (w.spelling ?? '').toLowerCase()
        const def = w.definition.join(' ').toLowerCase()
        return sp.includes(q) || def.includes(q)
      })
      .slice(0, 80)
  }, [snapshot, query, excludeWordId])

  return (
    <div
      className="fixed inset-0 z-[1100] bg-bg text-fg flex justify-center overflow-hidden"
      role="dialog"
      aria-modal="true"
      aria-label={title}
    >
      <div className="w-full max-w-[625px] h-[100dvh] flex flex-col px-4 py-4 gap-3">
        <div className="flex items-center justify-between gap-2 shrink-0">
          <h2 className="text-base font-semibold">{title}</h2>
          <button
            type="button"
            onClick={onClose}
            aria-label="close"
            className="inline-flex h-10 w-10 items-center justify-center rounded-[6px] border border-fg cursor-pointer icon-btn"
          >
            <X className="h-5 w-5" />
          </button>
        </div>

        <input
          type="text"
          autoFocus
          value={query}
          onChange={(e) => setQuery(e.target.value)}
          placeholder="filter by spelling or definition..."
          className="w-full shrink-0 rounded-[6px] border border-fg bg-bg px-3 py-2 text-sm text-fg placeholder:text-fg-muted focus:outline-none"
        />

        <div className="flex-1 min-h-0 overflow-y-auto border-t border-fg">
          <ul className="m-0 p-0 list-none">
            {matches.map((w) => (
              <li key={w.id} className="border-b border-fg">
                <button
                  type="button"
                  onClick={() => onSelect(w)}
                  className="grid w-full grid-cols-[120px_1fr] items-center gap-3 px-2 py-2 text-left cursor-pointer surface-hover"
                >
                  <span className="flex items-center gap-2 min-w-0">
                    {w.spelling ? (
                      <Glyph spelling={w.spelling} className="w-7 h-7" />
                    ) : (
                      <span className="inline-block w-7 h-7 shrink-0" />
                    )}
                    <span className="font-mono text-sm font-bold truncate">
                      {w.spelling ?? ''}
                    </span>
                  </span>
                  <span className="text-sm truncate">
                    {w.definition.join(', ')}
                  </span>
                </button>
              </li>
            ))}
            {matches.length === 0 && (
              <li className="py-6 text-center text-sm text-fg-muted">
                no matching words
              </li>
            )}
          </ul>
        </div>
      </div>
    </div>
  )
}
