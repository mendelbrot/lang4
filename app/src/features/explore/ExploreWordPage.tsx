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
  const otherRelations = relations.filter(
    (rel) => rel.relationType.spelling_rule === 'none'
  )
  const examples = examplesByWordId.get(word.id) ?? []
  const soundFeatures = soundFeaturesByWordId.get(word.id) ?? []
  const derivationTokens = parseFormulaTokens(word.derivation)

  // Resolve 2x2 structural relation square (horizontal = complement, vertical = x_transform)
  // Fixed vertical axis: top row = base words, bottom row = x_transform words; current word's column on left.
  const findComplement = (wId: string) =>
    (relationsByWordId.get(wId) ?? []).find(
      (r) => r.relationType.spelling_rule === 'complement'
    )?.otherWord

  const findXForward = (wId: string) =>
    (relationsByWordId.get(wId) ?? []).find(
      (r) => r.relationType.spelling_rule === 'x_transform' && r.direction === 'forward'
    )?.otherWord

  const findXReverse = (wId: string) =>
    (relationsByWordId.get(wId) ?? []).find(
      (r) => r.relationType.spelling_rule === 'x_transform' && r.direction === 'reverse'
    )?.otherWord

  const baseOfCurrent = findXReverse(word.id)
  const isCurrentX = Boolean(baseOfCurrent)

  const topLeft = isCurrentX ? baseOfCurrent : word
  const bottomLeft = isCurrentX ? word : findXForward(word.id)
  const topRight = topLeft ? findComplement(topLeft.id) : undefined
  const bottomRight =
    (bottomLeft ? findComplement(bottomLeft.id) : undefined) ??
    (topRight ? findXForward(topRight.id) : undefined)

  const squareCells = [
    { key: 'tl', word: topLeft, isCurrent: !isCurrentX, align: 'left' as const },
    { key: 'tr', word: topRight, isCurrent: false, align: 'right' as const },
    { key: 'bl', word: bottomLeft, isCurrent: isCurrentX, align: 'left' as const },
    { key: 'br', word: bottomRight, isCurrent: false, align: 'right' as const },
  ]

  return (
    <main className="app-shell">
      <div className="space-y-6">
        {/* Main word box (fixed height so the quadrad below stays in place) */}
        <section className="flex flex-col h-[300px] rounded-[6px] border border-fg bg-bg overflow-hidden">
          <div className="grid grid-cols-[112px_minmax(84px,auto)_1fr] items-stretch border-b border-fg shrink-0">
            <div className="flex items-center justify-center p-2 border-r border-fg">
              {word.spelling ? (
                <Glyph spelling={word.spelling} className="w-24 h-24" />
              ) : (
                <span className="block w-24 h-24" />
              )}
            </div>
            <div className="flex items-start px-3 py-2 border-r border-fg font-mono text-3xl font-semibold">
              {word.spelling ?? ''}
            </div>
            <div className="flex items-start px-3 py-2 font-semibold">
              {word.definition[0] ?? ''}
            </div>
          </div>

          {/* Definitions & optional derivation */}
          <div className="flex-1 min-h-0 overflow-y-auto px-3 py-2.5 space-y-2.5">
            <div>{word.definition.join(', ')}</div>

            {derivationTokens.length > 0 && (
              <div className="space-y-1.5">
                <div className="text-sm">derivation</div>
                <ScriptLine tokens={derivationTokens} glyphClassName="w-8 h-8" interactive />
                <div className="font-mono text-sm">
                  {renderRomanizedFormula(derivationTokens, wordsById, categoriesById)}
                </div>
              </div>
            )}
          </div>

          {/* Origin & sound features */}
          <div className="shrink-0 border-t border-fg px-3 py-2 flex flex-wrap items-center justify-between gap-2 text-sm">
            <span className="min-h-[1.25em]">
              {word.origins ? `origin: ${word.origins}` : '\u00A0'}
            </span>
            {soundFeatures.length > 0 && (
              <span>{soundFeatures.map((sf) => sf.name).join(', ')}</span>
            )}
          </div>

          {/* Category */}
          {category ? (
            <Link
              to={`/explore/category/${category.slug}`}
              className="shrink-0 border-t border-fg px-3 py-2 text-sm surface-hover"
            >
              category: {category.name}
            </Link>
          ) : (
            <div className="shrink-0 border-t border-fg px-3 py-2 text-sm">
              category:
            </div>
          )}
        </section>

        {/* 2x2 Visual relation square (complement horizontal, x_transform vertical) */}
        <section className="space-y-2">
          <div className="inline-block rounded-[6px] border border-fg bg-bg overflow-hidden">
            <h2 className="border-b border-fg px-3 py-2 text-sm leading-snug">
              related words by
              <br />
              complement / x-transform
            </h2>
            <div className="grid grid-cols-2 grid-rows-2 gap-8 p-4">
              {squareCells.map((cell) => (
                <div
                  key={cell.key}
                  className="flex h-20 w-20 items-center justify-center"
                >
                  {cell.word ? (
                    cell.isCurrent ? (
                      cell.word.spelling ? (
                        <Glyph spelling={cell.word.spelling} className="w-16 h-16" />
                      ) : (
                        <span className="block w-16 h-16" />
                      )
                    ) : (
                      <InteractiveGlyph
                        word={cell.word}
                        glyphClassName="w-16 h-16"
                        buttonClassName="border border-fg p-1.5"
                        popupAlign={cell.align}
                        open={openRelKey === cell.key}
                        onToggle={() =>
                          setOpenRelKey(openRelKey === cell.key ? null : cell.key)
                        }
                        onClose={() =>
                          setOpenRelKey((cur) => (cur === cell.key ? null : cur))
                        }
                      />
                    )
                  ) : (
                    <span className="block w-16 h-16" aria-hidden="true" />
                  )}
                </div>
              ))}
            </div>
          </div>

          {otherRelations.length > 0 && (
            <ul className="m-0 pt-2 p-0 list-none border-t border-fg">
              {otherRelations.map((rel) => {
                const relKey = `${rel.relation.id}-${rel.direction}`
                return (
                  <li
                    key={relKey}
                    className="flex items-center justify-between gap-3 border-b border-fg px-2 py-2"
                  >
                    <span className="text-sm">{rel.label}</span>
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
          )}
        </section>

        {/* Groups */}
        {groups.length > 0 && (
          <section className="rounded-[6px] border border-fg bg-bg overflow-hidden">
            <h2 className="border-b border-fg px-3 py-2 text-sm tracking-wider">
              groups
            </h2>
            <div className="flex flex-wrap gap-2 p-3">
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

        {/* Expanded markdown definition */}
        {word.expanded_md.trim() && (
          <section>
            <ExpandableMarkdown
              source={word.expanded_md}
              title="expanded definition"
              framed
            />
          </section>
        )}

        {/* Examples */}
        {examples.length > 0 && (
          <section className="space-y-2.5">
            <h2 className="inline-block rounded-[6px] border border-fg bg-bg px-3 py-2 text-sm tracking-wider">
              examples
            </h2>
            <div className="space-y-2.5">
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
