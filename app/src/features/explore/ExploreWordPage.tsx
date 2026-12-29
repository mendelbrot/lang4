import { useState } from 'react'
import { Link, useParams } from 'react-router'
import { useLexicon } from '../../lib/lexicon'
import { parseFormulaTokens, renderRomanizedFormula } from '../../lib/tokens'
import { Glyph } from '../../components/Glyph'
import { InteractiveGlyph } from '../../components/InteractiveGlyph'
import { ScriptLine } from '../../components/ScriptLine'
import { ExpandableMarkdown } from '../../components/ExpandableMarkdown'
import { ExampleCard } from '../../components/ExampleCard'

export function ExploreWordPage() {
  const { wordKey } = useParams<{ wordKey: string }>()
  const [openRelKey, setOpenRelKey] = useState<string | null>(null)
  const {
    wordsById,
    wordsBySpelling,
    categoriesById,
    groupsByWordId,
    relationsByWordId,
    examplesByWordId,
    soundFeaturesByWordId,
    loading,
  } = useLexicon()

  const decodedKey = wordKey ? decodeURIComponent(wordKey) : undefined
  const word = decodedKey
    ? wordsBySpelling.get(decodedKey.toLowerCase()) ?? wordsById.get(decodedKey)
    : undefined

  if (loading && !word) {
    return (
      <main className="app-shell">
        <p className="text-sm text-fg-muted">loading...</p>
      </main>
    )
  }

  if (!word) {
    return (
      <main className="app-shell">
        <p className="text-error">word not found.</p>
      </main>
    )
  }

  const category = categoriesById.get(word.category_id)
  const groups = groupsByWordId.get(word.id) ?? []
  const relations = relationsByWordId.get(word.id) ?? []
  const examples = examplesByWordId.get(word.id) ?? []
  const soundFeatures = soundFeaturesByWordId.get(word.id) ?? []
  const derivationTokens = parseFormulaTokens(word.derivation)

  return (
    <main className="app-shell">
      <h1 className="mb-4 text-[2rem] font-medium">
        word: {word.spelling ?? word.definition[0] ?? ''}
      </h1>
      <div className="space-y-6">
        {/* Main word box */}
        <section className="rounded-[6px] border border-fg overflow-hidden">
          <div className="grid grid-cols-[72px_minmax(84px,auto)_1fr_auto] items-stretch border-b border-fg">
            <div className="flex items-center justify-center p-2 border-r border-fg">
              {word.spelling ? (
                <Glyph spelling={word.spelling} className="w-12 h-12" />
              ) : (
                <span className="block w-12 h-12" />
              )}
            </div>
            <div className="flex items-center px-3 py-2 border-r border-fg font-mono text-xl font-bold">
              {word.spelling ?? ''}
            </div>
            <div className="flex items-center px-3 py-2 font-semibold border-r border-fg">
              {word.definition[0] ?? ''}
            </div>
            {category ? (
              <Link
                to={`/explore/category/${category.slug}`}
                className="flex items-center px-3 py-2 font-mono text-sm surface-hover"
              >
                {category.name}
              </Link>
            ) : (
              <div className="flex items-center px-3 py-2 font-mono text-sm" />
            )}
          </div>

          {/* Definitions */}
          <div className="px-3 py-2.5">{word.definition.join(', ')}</div>

          {/* Derivation */}
          {derivationTokens.length > 0 && (
            <div className="border-t border-fg px-3 py-2.5 space-y-1.5">
              <div className="text-xs font-mono">derivation</div>
              <ScriptLine tokens={derivationTokens} glyphClassName="w-7 h-7" interactive />
              <div className="font-mono text-sm">
                {renderRomanizedFormula(derivationTokens, wordsById, categoriesById)}
              </div>
            </div>
          )}

          {/* Origins & sound features */}
          {(word.origins || soundFeatures.length > 0) && (
            <div className="border-t border-fg px-3 py-2 flex flex-wrap items-center justify-between gap-2 text-xs font-mono">
              {word.origins && <span>origin: {word.origins}</span>}
              {soundFeatures.length > 0 && (
                <span>{soundFeatures.map((sf) => sf.name).join(', ')}</span>
              )}
            </div>
          )}

          {/* Expanded markdown definition */}
          {word.expanded_md.trim() && (
            <div className="border-t border-fg">
              <ExpandableMarkdown source={word.expanded_md} framed={false} />
            </div>
          )}
        </section>

        {/* Groups */}
        {groups.length > 0 && (
          <section className="space-y-2">
            <h2 className="text-sm font-mono tracking-wider">groups</h2>
            <div className="flex flex-wrap gap-2">
              {groups.map((g) => (
                <Link
                  key={g.id}
                  to={`/explore/group/${g.slug}`}
                  className="rounded-[6px] border border-fg px-2.5 py-1 text-sm surface-hover"
                >
                  {g.name}
                </Link>
              ))}
            </div>
          </section>
        )}

        {/* Relations */}
        {relations.length > 0 && (
          <section className="space-y-2">
            <h2 className="text-sm font-mono tracking-wider">relations</h2>
            <ul className="m-0 p-0 list-none border-t border-fg">
              {relations.map((rel) => {
                const relKey = `${rel.relation.id}-${rel.direction}`
                return (
                  <li
                    key={relKey}
                    className="flex items-center justify-between gap-3 border-b border-fg px-2 py-2"
                  >
                    <span className="text-xs font-mono">{rel.label}</span>
                    <InteractiveGlyph
                      word={rel.otherWord}
                      glyphClassName="w-8 h-8"
                      popupAlign="right"
                      open={openRelKey === relKey}
                      onToggle={() =>
                        setOpenRelKey(openRelKey === relKey ? null : relKey)
                      }
                      onClose={() =>
                        setOpenRelKey((cur) => (cur === relKey ? null : cur))
                      }
                    />
                  </li>
                )
              })}
            </ul>
          </section>
        )}

        {/* Examples */}
        {examples.length > 0 && (
          <section className="space-y-2.5">
            <h2 className="text-sm font-mono tracking-wider">examples</h2>
            <div className="pl-4 sm:pl-8 space-y-2.5">
              {examples.map(({ example, highlights }) => (
                <ExampleCard
                  key={example.id}
                  example={example}
                  highlights={highlights}
                />
              ))}
            </div>
          </section>
        )}
      </div>
    </main>
  )
}
