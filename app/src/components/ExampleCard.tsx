import { Link } from 'react-router'
import { Pencil } from 'lucide-react'
import { useAuth } from '../features/auth/AuthContext'
import { useLexicon } from '../lib/lexicon'
import { parseFormulaTokens, renderRomanizedFormula } from '../lib/tokens'
import type { Tables } from '../lib/database.types'
import { ScriptLine } from './ScriptLine'

interface ExampleCardProps {
  example: Tables<'examples'>
  highlights?: string[]
}

export function ExampleCard({ example, highlights = [] }: ExampleCardProps) {
  const { isEditor } = useAuth()
  const { wordsById, categoriesById } = useLexicon()

  const tokens = parseFormulaTokens(example.formula_tokens)
  const romanized = renderRomanizedFormula(tokens, wordsById, categoriesById)

  return (
    <div className="rounded-[6px] border border-fg overflow-hidden">
      <div className="flex items-start justify-between gap-2 border-b border-fg px-3 py-2">
        <div className="whitespace-pre-wrap">{example.english}</div>
        {isEditor && (
          <Link
            to={`/edit/example/${example.id}`}
            aria-label="edit example"
            title="edit example"
            className="inline-flex h-6 w-6 shrink-0 items-center justify-center icon-btn"
          >
            <Pencil className="h-3.5 w-3.5" />
          </Link>
        )}
      </div>

      <div className="border-b border-fg px-3 py-2 min-h-[48px] flex items-center">
        {tokens.length > 0 && (
          <ScriptLine tokens={tokens} glyphClassName="w-[34px] h-[34px]" interactive />
        )}
      </div>

      <div
        className={`px-3 py-2 font-mono text-sm whitespace-pre-wrap ${
          highlights.length > 0 ? 'border-b border-fg' : ''
        }`}
      >
        {romanized}
      </div>

      {highlights.length > 0 && (
        <div className="px-3 py-2 text-xs font-mono space-y-0.5">
          {highlights.map((h) => (
            <div key={h}>{h}</div>
          ))}
        </div>
      )}
    </div>
  )
}
