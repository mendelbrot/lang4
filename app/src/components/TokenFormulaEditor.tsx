import { useState } from 'react'
import { ChevronLeft, ChevronRight, Plus, X } from 'lucide-react'
import { useLexicon } from '../lib/lexicon'
import { renderRomanizedFormula, type FormulaToken } from '../lib/tokens'
import type { Tables } from '../lib/database.types'
import { Glyph } from './Glyph'
import { ScriptLine } from './ScriptLine'
import { WordPickerModal } from './WordPickerModal'

interface TokenFormulaEditorProps {
  label: string
  tokens: FormulaToken[]
  onChange: (tokens: FormulaToken[]) => void
  allowSpecials?: boolean
  allowLiteral?: boolean
  emptyHint?: string
}

export function TokenFormulaEditor({
  label,
  tokens,
  onChange,
  allowSpecials = true,
  allowLiteral = true,
  emptyHint = 'no tokens yet',
}: TokenFormulaEditorProps) {
  const { wordsById, categoriesById } = useLexicon()
  const [pickerOpen, setPickerOpen] = useState(false)
  const [literalInput, setLiteralInput] = useState('')
  const [addingLiteral, setAddingLiteral] = useState(false)

  function addWord(w: Tables<'words'>) {
    onChange([...tokens, { type: 'word', word_id: w.id }])
    setPickerOpen(false)
  }

  function addSpecial(value: 'dash' | 'space' | 'newline') {
    onChange([...tokens, { type: 'special', value }])
  }

  function addLiteral() {
    const clean = literalInput.trim()
    if (!clean) return
    onChange([...tokens, { type: 'literal', text: clean }])
    setLiteralInput('')
    setAddingLiteral(false)
  }

  function removeAt(idx: number) {
    onChange(tokens.filter((_, i) => i !== idx))
  }

  function move(idx: number, delta: -1 | 1) {
    const target = idx + delta
    if (target < 0 || target >= tokens.length) return
    const next = [...tokens]
    ;[next[idx], next[target]] = [next[target], next[idx]]
    onChange(next)
  }

  const romanized = renderRomanizedFormula(tokens, wordsById, categoriesById)

  return (
    <section className="space-y-2.5 rounded-[6px] border border-fg p-3">
      <div className="flex flex-wrap items-center justify-between gap-2">
        <span className="text-xs font-mono">{label}</span>
        <div className="flex flex-wrap items-center gap-1.5">
          <button
            type="button"
            onClick={() => setPickerOpen(true)}
            className="inline-flex items-center gap-1 rounded-[6px] border border-fg px-2 py-1 text-xs font-mono cursor-pointer surface-hover"
          >
            <Plus className="h-3.5 w-3.5" />
            <span>word</span>
          </button>
          {allowSpecials && (
            <>
              <button
                type="button"
                onClick={() => addSpecial('dash')}
                className="rounded-[6px] border border-fg px-2 py-1 text-xs font-mono cursor-pointer surface-hover"
                title="add dash / period"
              >
                .
              </button>
              <button
                type="button"
                onClick={() => addSpecial('space')}
                className="rounded-[6px] border border-fg px-2 py-1 text-xs font-mono cursor-pointer surface-hover"
                title="add explicit space"
              >
                _
              </button>
              <button
                type="button"
                onClick={() => addSpecial('newline')}
                className="rounded-[6px] border border-fg px-2 py-1 text-xs font-mono cursor-pointer surface-hover"
                title="add line break"
              >
                ↵
              </button>
            </>
          )}
          {allowLiteral && (
            <button
              type="button"
              onClick={() => setAddingLiteral((v) => !v)}
              className="rounded-[6px] border border-fg px-2 py-1 text-xs font-mono cursor-pointer surface-hover"
            >
              + literal
            </button>
          )}
        </div>
      </div>

      {addingLiteral && (
        <div className="flex items-center gap-2">
          <input
            type="text"
            value={literalInput}
            onChange={(e) => setLiteralInput(e.target.value)}
            onKeyDown={(e) => {
              if (e.key === 'Enter') {
                e.preventDefault()
                addLiteral()
              }
            }}
            placeholder="literal text (e.g. Sam)..."
            className="flex-1 rounded-[6px] border border-fg bg-bg px-2.5 py-1.5 text-xs font-mono text-fg placeholder:text-fg-muted focus:outline-none"
          />
          <button
            type="button"
            onClick={addLiteral}
            className="rounded-[6px] border border-fg px-2.5 py-1.5 text-xs font-mono cursor-pointer surface-hover"
          >
            add
          </button>
        </div>
      )}

      {/* Live script + romanized preview */}
      {tokens.length > 0 ? (
        <div className="space-y-2 border-t border-fg pt-2.5">
          <ScriptLine tokens={tokens} glyphClassName="w-8 h-8" />
          <div className="font-mono text-sm whitespace-pre-wrap">{romanized}</div>
        </div>
      ) : (
        <p className="text-xs text-fg-muted">{emptyHint}</p>
      )}

      {/* Editable token chips */}
      {tokens.length > 0 && (
        <div className="flex flex-wrap gap-1.5 border-t border-fg pt-2.5">
          {tokens.map((tok, idx) => {
            const w = tok.type === 'word' ? wordsById.get(tok.word_id) : undefined
            const chipLabel =
              tok.type === 'word'
                ? w?.spelling || w?.definition[0] || '?'
                : tok.type === 'special'
                  ? tok.value === 'dash'
                    ? '.'
                    : tok.value === 'space'
                      ? '_'
                      : '↵'
                  : `"${tok.text}"`

            return (
              <span
                key={idx}
                className="inline-flex items-center gap-1 rounded-[6px] border border-fg px-1.5 py-1 text-xs font-mono"
              >
                {tok.type === 'word' && w?.spelling && (
                  <Glyph spelling={w.spelling} className="w-4 h-4" />
                )}
                <span>{chipLabel}</span>
                <button
                  type="button"
                  disabled={idx === 0}
                  onClick={() => move(idx, -1)}
                  aria-label="move left"
                  className="cursor-pointer icon-btn disabled:text-fg-muted disabled:cursor-default"
                >
                  <ChevronLeft className="h-3.5 w-3.5" />
                </button>
                <button
                  type="button"
                  disabled={idx === tokens.length - 1}
                  onClick={() => move(idx, 1)}
                  aria-label="move right"
                  className="cursor-pointer icon-btn disabled:text-fg-muted disabled:cursor-default"
                >
                  <ChevronRight className="h-3.5 w-3.5" />
                </button>
                <button
                  type="button"
                  onClick={() => removeAt(idx)}
                  aria-label="remove token"
                  className="cursor-pointer icon-btn"
                >
                  <X className="h-3.5 w-3.5 text-error" />
                </button>
              </span>
            )
          })}
        </div>
      )}

      {pickerOpen && (
        <WordPickerModal
          title="add word token"
          onSelect={addWord}
          onClose={() => setPickerOpen(false)}
        />
      )}
    </section>
  )
}
