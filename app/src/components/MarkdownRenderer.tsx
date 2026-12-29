import ReactMarkdown from 'react-markdown'
import remarkDirective from 'remark-directive'
import { visit } from 'unist-util-visit'
import { Link } from 'react-router'
import { useLexicon } from '../lib/lexicon'
import { wordUrl } from '../lib/wordUrl'
import { parseFormulaTokens, renderRomanizedFormula } from '../lib/tokens'
import { Glyph } from './Glyph'
import { ScriptLine } from './ScriptLine'

function remarkLexiconDirectives() {
  return (tree: Parameters<typeof visit>[0]) => {
    visit(tree, (node) => {
      const n = node as {
        type: string
        name?: string
        attributes?: Record<string, string>
        data?: Record<string, unknown>
      }
      if (
        n.type === 'textDirective' ||
        n.type === 'leafDirective' ||
        n.type === 'containerDirective'
      ) {
        const data = (n.data ||= {})
        if (n.name === 'word') {
          data.hName = 'lex-word'
          data.hProperties = n.attributes ?? {}
        } else if (n.name === 'script') {
          data.hName = 'lex-script'
          data.hProperties = n.attributes ?? {}
        } else if (n.name === 'example') {
          data.hName = 'lex-example'
          data.hProperties = n.attributes ?? {}
        }
      }
    })
  }
}

interface MarkdownRendererProps {
  source: string
  className?: string
}

export function MarkdownRenderer({ source, className = '' }: MarkdownRendererProps) {
  const { wordsById, categoriesById, examplesById } = useLexicon()

  if (!source.trim()) return null

  return (
    <div className={`prose ${className}`}>
      <ReactMarkdown
        remarkPlugins={[remarkDirective, remarkLexiconDirectives]}
        components={
          {
            'lex-word': ({
              id,
              glyph,
              children,
            }: {
              id?: string
              glyph?: string
              children?: React.ReactNode
            }) => {
              const word = id ? wordsById.get(id) : undefined
              if (!word) {
                return <code className="text-warning">{children || id || '?'}</code>
              }
              const showGlyph = glyph !== undefined && glyph !== 'false'
              return (
                <Link
                  to={wordUrl(word)}
                  className="inline-flex items-center gap-1 rounded-[4px] border border-fg px-1.5 py-0.5 text-sm !no-underline surface-hover align-baseline"
                  title={word.definition.join(', ')}
                >
                  {showGlyph && word.spelling && (
                    <Glyph spelling={word.spelling} className="w-4 h-4" />
                  )}
                  <span className="font-mono font-semibold">
                    {word.spelling ?? (word.definition[0] || children || '?')}
                  </span>
                </Link>
              )
            },
            'lex-script': ({ children }: { children?: React.ReactNode }) => {
              const raw = typeof children === 'string' ? children : String(children ?? '')
              return (
                <div className="my-2">
                  <ScriptLine text={raw} interactive />
                </div>
              )
            },
            'lex-example': ({ id }: { id?: string }) => {
              const ex = id ? examplesById.get(id) : undefined
              if (!ex) return null
              const tokens = parseFormulaTokens(ex.formula_tokens)
              const romanized = renderRomanizedFormula(tokens, wordsById, categoriesById)
              return (
                <div className="my-3 rounded-[6px] border border-fg overflow-hidden">
                  <div className="border-b border-fg px-3 py-2">{ex.english}</div>
                  {tokens.length > 0 && (
                    <>
                      <div className="border-b border-fg px-3 py-2">
                        <ScriptLine tokens={tokens} glyphClassName="w-8 h-8" interactive />
                      </div>
                      <div className="px-3 py-2 font-mono text-sm">{romanized}</div>
                    </>
                  )}
                </div>
              )
            },
          } as Record<string, unknown>
        }
      >
        {source}
      </ReactMarkdown>
    </div>
  )
}
