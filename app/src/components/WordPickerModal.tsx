import { useEffect } from 'react'
import { X } from 'lucide-react'
import type { Tables } from '../lib/database.types'
import { WordSearchList } from './WordSearchList'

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
  useEffect(() => {
    const onKeyDown = (e: KeyboardEvent) => {
      if (e.key === 'Escape') onClose()
    }
    window.addEventListener('keydown', onKeyDown)
    return () => window.removeEventListener('keydown', onKeyDown)
  }, [onClose])

  return (
    <div
      className="fixed inset-0 z-[1100] bg-bg text-fg flex justify-center overflow-hidden"
      role="dialog"
      aria-modal="true"
      aria-label={title}
    >
      <div className="w-full max-w-[625px] h-[100dvh] flex flex-col px-4 pt-4 gap-3">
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

        <WordSearchList
          excludeWordId={excludeWordId}
          onSelectWord={onSelect}
          autoFocusSpelling
        />
      </div>
    </div>
  )
}
