import { useState } from 'react'
import { Link } from 'react-router'
import { useLexicon } from '../lib/lexicon'
import type { FormulaToken } from '../lib/tokens'
import { Glyph } from './Glyph'

const TEXT_TOKEN_RE = /_|\.|[A-Z][a-z]*|[a-z]+|[0-9]+|\S/g

interface ScriptLineProps {
  tokens?: FormulaToken[]
  text?: string
  glyphClassName?: string
  interactive?: boolean
}

export function ScriptLine({
  tokens,
  text,
  glyphClassName = 'w-8 h-8',
  interactive = false,
}: ScriptLineProps) {
  const { wordsById, wordsBySpelling } = useLexicon()
  const [selectedIdx, setSelectedIdx] = useState<number | null>(null)

  const lines: FormulaToken[][] = [[]]
  if (tokens) {
    for (const tok of tokens) {
      if (tok.type === 'special' && tok.value === 'newline') {
        lines.push([])
      } else {
        lines[lines.length - 1].push(tok)
      }
    }
  } else if (text) {
    const rawLines = text.replace(/\\n/g, '\n').split('\n')
    rawLines.forEach((rawLine, lineIdx) => {
      if (lineIdx > 0) lines.push([])
      const matches = rawLine.match(TEXT_TOKEN_RE) ?? []
      for (const m of matches) {
        if (m === '.') {
          lines[lines.length - 1].push({ type: 'special', value: 'dash' })
        } else if (m === '_') {
          lines[lines.length - 1].push({ type: 'special', value: 'space' })
        } else {
          const w = wordsBySpelling.get(m.toLowerCase())
          if (w) {
            lines[lines.length - 1].push({ type: 'word', word_id: w.id })
          } else {
            lines[lines.length - 1].push({ type: 'literal', text: m.toLowerCase() })
          }
        }
      }
    })
  }

  let globalIdx = 0

  return (
    <div className="inline-flex flex-col items-start gap-1.5">
      {lines.map((line, lIdx) => (
        <div key={lIdx} className="inline-flex flex-wrap items-center gap-1">
          {line.map((tok) => {
            const idx = globalIdx++
            if (tok.type === 'special') {
              return (
                <Glyph
                  key={idx}
                  special={tok.value === 'dash' ? 'dash' : 'space'}
                  className={glyphClassName}
                />
              )
            }
            const word = tok.type === 'word' ? wordsById.get(tok.word_id) : undefined
            const spelling = tok.type === 'word' ? word?.spelling ?? null : tok.text
            const isOpen = interactive && selectedIdx === idx

            if (!interactive) {
              return <Glyph key={idx} spelling={spelling} className={glyphClassName} />
            }

            return (
              <span key={idx} className="relative inline-flex">
                <button
                  type="button"
                  onClick={() => setSelectedIdx(isOpen ? null : idx)}
                  className={`inline-flex items-center justify-center rounded-[6px] p-0.5 cursor-pointer surface-hover ${
                    isOpen ? 'surface-active' : ''
                  }`}
                >
                  <Glyph spelling={spelling} className={glyphClassName} />
                </button>
                {isOpen && (
                  <div className="absolute left-0 top-full z-50 mt-1.5 min-w-36 rounded-[6px] border border-fg bg-bg px-2.5 py-1.5 text-left text-sm text-fg">
                    <div className="font-bold">{spelling ?? '—'}</div>
                    {word && (
                      <>
                        <div className="text-xs">{word.definition[0] ?? ''}</div>
                        <Link
                          to={`/explore/word/${word.id}`}
                          onClick={() => setSelectedIdx(null)}
                          className="mt-1 inline-block text-xs"
                        >
                          open word
                        </Link>
                      </>
                    )}
                  </div>
                )}
              </span>
            )
          })}
        </div>
      ))}
    </div>
  )
}
