import { Link, useParams } from 'react-router'
import { useLexicon } from '../../lib/lexicon'
import { parseFormulaTokens, renderRomanizedFormula } from '../../lib/tokens'
import { Glyph } from '../../components/Glyph'
import { ScriptLine } from '../../components/ScriptLine'
import { ExpandableMarkdown } from '../../components/ExpandableMarkdown'
import { PageNav } from '../../components/PageNav'
import { ExploreNavFab } from './ExploreNavFab'

export function ExploreWordPage() {
  const { id } = useParams<{ id: string }>()
  const {
    wordsById,
    categoriesById,
    groupsByWordId,
    relationsByWordId,
    examplesByWordId,
    loading,
  } = useLexicon()

  const word = id ? wordsById.get(id) : undefined

  if (loading && !word) {
    return (
      <main className="app-shell">
        <p className="text-sm text-fg-muted">loading...</p>
      </main>
    )
  }

  if (!word) {
    return (
      <main className="app-shell space-y-4">
        <Link to="/explore">back to explore</Link>
        <p className="text-error">Word not found.</p>
      </main>
    )
  }

  const category = categoriesById.get(word.category_id)
  const groups = groupsByWordId.get(word.id) ?? []
  const relations = relationsByWordId.get(word.id) ?? []
  const examples = examplesByWordId.get(word.id) ?? []
  const derivationTokens = parseFormulaTokens(word.derivation)

  return (
    <main className="app-shell">
      <PageNav className="mb-5" />
      <h1 className="mb-4 text-[2rem] font-medium">
        word: {word.spelling ?? word.definition[0] ?? '—'}
      </h1>
      <div className="space-y-6">
      {/* Main word box */}
      <section className="rounded-[6px] border border-fg overflow-hidden">
        <div className="grid grid-cols-[72px_minmax(84px,auto)_1fr] items-stretch border-b border-fg">
          <div className="flex items-center justify-center p-2 border-r border-fg">
            {word.spelling ? (
              <Glyph spelling={word.spelling} className="w-12 h-12" />
            ) : (
              <span className="text-sm text-fg-muted">—</span>
            )}
          </div>
          <div className="flex items-center px-3 py-2 border-r border-fg font-mono text-xl font-bold">
            {word.spelling ?? '—'}
          </div>
          <div className="flex items-center justify-between gap-2 px-3 py-2">
            <span className="font-semibold">{word.definition[0] ?? ''}</span>
            {category && (
              <Link
                to={`/explore/category/${category.slug}`}
                className="shrink-0 rounded-[4px] px-1.5 py-0.5 font-mono text-xs surface-hover"
              >
                {category.name}
              </Link>
            )}
          </div>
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

        {/* Origins & sound tags */}
        {(word.origins || word.sound_tags.length > 0) && (
          <div className="border-t border-fg px-3 py-2 flex flex-wrap items-center justify-between gap-2 text-xs font-mono text-fg-muted">
            <span>{word.origins}</span>
            {word.sound_tags.length > 0 && (
              <span>{word.sound_tags.join(', ')}</span>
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
          <h2 className="text-sm font-mono uppercase tracking-wider">groups</h2>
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
          <h2 className="text-sm font-mono uppercase tracking-wider">relations</h2>
          <ul className="m-0 p-0 list-none border-t border-fg">
            {relations.map((rel) => (
              <li
                key={`${rel.relation.id}-${rel.direction}`}
                className="border-b border-fg"
              >
                <Link
                  to={`/explore/word/${rel.otherWord.id}`}
                  className="flex items-center justify-between gap-3 px-2 py-2 surface-hover"
                >
                  <span className="text-xs font-mono">{rel.label}</span>
                  <span className="flex items-center gap-2 min-w-0">
                    {rel.otherWord.spelling && (
                      <Glyph spelling={rel.otherWord.spelling} className="w-7 h-7" />
                    )}
                    <span className="font-mono font-bold">
                      {rel.otherWord.spelling ?? '—'}
                    </span>
                    <span className="text-sm truncate">
                      {rel.otherWord.definition[0] ?? ''}
                    </span>
                  </span>
                </Link>
              </li>
            ))}
          </ul>
        </section>
      )}

      {/* Examples */}
      {examples.length > 0 && (
        <section className="space-y-2.5">
          <h2 className="text-sm font-mono uppercase tracking-wider">examples</h2>
          <div className="pl-4 sm:pl-8 space-y-2.5">
            {examples.map(({ example, highlights }) => {
              const tokens = parseFormulaTokens(example.formula_tokens)
              const romanized = renderRomanizedFormula(tokens, wordsById, categoriesById)
              return (
                <div
                  key={example.id}
                  className="rounded-[6px] border border-fg overflow-hidden"
                >
                  <div className="border-b border-fg px-3 py-2 whitespace-pre-wrap">
                    {example.english}
                  </div>
                  <div className="border-b border-fg px-3 py-2 min-h-[48px] flex items-center">
                    {tokens.length > 0 && (
                      <ScriptLine
                        tokens={tokens}
                        glyphClassName="w-[34px] h-[34px]"
                        interactive
                      />
                    )}
                  </div>
                  <div className="border-b border-fg px-3 py-2 font-mono text-sm whitespace-pre-wrap">
                    {romanized}
                  </div>
                  {highlights.length > 0 && (
                    <div className="px-3 py-2 text-xs font-mono text-fg-muted space-y-0.5">
                      {highlights.map((h) => (
                        <div key={h}>{h}</div>
                      ))}
                    </div>
                  )}
                </div>
              )
            })}
          </div>
        </section>
      )}

      </div>
      <PageNav className="mt-8" />
      <ExploreNavFab context={{ kind: 'word', wordId: word.id }} />
    </main>
  )
}
