import { useState } from 'react'
import { useLexicon } from '../lib/lexicon'
import type { FormulaToken } from '../lib/tokens'
import { Glyph } from './Glyph'
import { InteractiveGlyph } from './InteractiveGlyph'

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
            const fallbackSpelling = tok.type === 'literal' ? tok.text : null

            if (!interactive) {
              return (
                <Glyph
                  key={idx}
                  spelling={word?.spelling ?? fallbackSpelling}
                  className={glyphClassName}
                />
              )
            }

            return (
              <InteractiveGlyph
                key={idx}
                word={word}
                fallbackSpelling={fallbackSpelling}
                glyphClassName={glyphClassName}
                open={selectedIdx === idx}
                onToggle={() => setSelectedIdx(selectedIdx === idx ? null : idx)}
                onClose={() => setSelectedIdx((cur) => (cur === idx ? null : cur))}
              />
            )
          })}
        </div>
      ))}
    </div>
  )
}
