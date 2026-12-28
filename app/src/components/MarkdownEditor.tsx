import { useRef, useState } from 'react'
import type { Tables } from '../lib/database.types'
import { MarkdownRenderer } from './MarkdownRenderer'
import { WordPickerModal } from './WordPickerModal'

interface MarkdownEditorProps {
  id: string
  label: string
  value: string
  onChange: (value: string) => void
  rows?: number
}

export function MarkdownEditor({
  id,
  label,
  value,
  onChange,
  rows = 8,
}: MarkdownEditorProps) {
  const [preview, setPreview] = useState(false)
  const [pickerOpen, setPickerOpen] = useState(false)
  const textareaRef = useRef<HTMLTextAreaElement>(null)

  function handleInsertWord(target: Tables<'words'>) {
    const gloss = target.definition[0] || target.spelling || 'word'
    const directive = `:word[${gloss}]{id="${target.id}"}`
    const el = textareaRef.current
    if (el) {
      const start = el.selectionStart ?? value.length
      const end = el.selectionEnd ?? value.length
      onChange(value.slice(0, start) + directive + value.slice(end))
    } else {
      onChange(value ? `${value} ${directive}` : directive)
    }
    setPickerOpen(false)
  }

  return (
    <div className="space-y-1.5">
      <div className="flex items-center justify-between gap-2">
        <label className="block text-xs font-mono" htmlFor={id}>
          {label}
        </label>
        <div className="flex items-center gap-2">
          {!preview && (
            <button
              type="button"
              onClick={() => setPickerOpen(true)}
              className="rounded-[6px] border border-fg px-2 py-0.5 text-xs font-mono cursor-pointer surface-hover"
            >
              + insert word
            </button>
          )}
          <button
            type="button"
            onClick={() => setPreview((p) => !p)}
            className="rounded-[6px] border border-fg px-2 py-0.5 text-xs font-mono cursor-pointer surface-hover"
          >
            {preview ? 'edit' : 'preview'}
          </button>
        </div>
      </div>

      {preview ? (
        <div className="min-h-32 rounded-[6px] border border-fg p-3">
          <MarkdownRenderer source={value} />
        </div>
      ) : (
        <textarea
          ref={textareaRef}
          id={id}
          rows={rows}
          value={value}
          onChange={(e) => onChange(e.target.value)}
          className="w-full rounded-[6px] border border-fg bg-bg px-3 py-2 font-mono text-sm text-fg focus:outline-none"
        />
      )}

      {pickerOpen && (
        <WordPickerModal
          title="insert word reference"
          onSelect={handleInsertWord}
          onClose={() => setPickerOpen(false)}
        />
      )}
    </div>
  )
}
