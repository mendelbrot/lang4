import { Link, useParams } from 'react-router'
import { useLexicon } from '../../lib/lexicon'
import { wordUrl } from '../../lib/wordUrl'
import { Glyph } from '../../components/Glyph'
import { ExpandableMarkdown } from '../../components/ExpandableMarkdown'

export function ExploreCategoryPage() {
  const { slug } = useParams<{ slug: string }>()
  const {
    categoriesBySlug,
    groupsByCategoryId,
    wordsByCategoryId,
    loading,
  } = useLexicon()

  const category = slug ? categoriesBySlug.get(slug) : undefined

  if (loading && !category) {
    return (
      <main className="app-shell">
        <p className="text-sm text-fg-muted">loading...</p>
      </main>
    )
  }

  if (!category) {
    return (
      <main className="app-shell">
        <p className="text-error">category not found.</p>
      </main>
    )
  }

  const groups = groupsByCategoryId.get(category.id) ?? []
  const words = wordsByCategoryId.get(category.id) ?? []
  const hasBody = Boolean(category.description.trim() || category.expanded_md.trim())

  return (
    <main className="app-shell">
      <div className="space-y-6">
        {/* Structured category info box */}
        <section className="rounded-[6px] border border-fg bg-bg overflow-hidden">
          <div
            className={`grid grid-cols-[1fr_auto_auto] items-stretch ${
              hasBody ? 'border-b border-fg' : ''
            }`}
          >
            <div className="flex items-center px-3 py-2 font-semibold border-r border-fg">
              category: {category.name}
            </div>
            <div className="flex items-center px-3 py-2 text-sm border-r border-fg">
              {category.type}
            </div>
            <div className="flex items-center px-3 py-2 text-sm">
              {category.shape}
            </div>
          </div>

          {category.description.trim() && (
            <div className="px-3 py-2.5 text-sm">{category.description}</div>
          )}

          {category.expanded_md.trim() && (
            <div className={category.description.trim() ? 'border-t border-fg' : ''}>
              <ExpandableMarkdown source={category.expanded_md} framed={false} />
            </div>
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

        {/* Words */}
        <section className="space-y-2">
          <h2 className="text-sm tracking-wider">words</h2>
          <div className="grid grid-cols-[repeat(auto-fill,minmax(84px,1fr))] gap-2.5">
            {words.map((w) => (
              <Link
                key={w.id}
                to={wordUrl(w)}
                className="flex flex-col items-center rounded-[6px] border border-fg bg-bg p-1.5 text-center surface-hover"
              >
                {w.spelling ? (
                  <Glyph spelling={w.spelling} className="w-16 h-16" />
                ) : (
                  <span className="block w-16 h-16" />
                )}
                <span className="mt-1.5 min-h-[1.2em] font-mono text-sm font-semibold leading-tight">
                  {w.spelling ?? ''}
                </span>
                <span className="mt-0.5 text-sm leading-tight break-words">
                  {w.definition[0] ?? ''}
                </span>
              </Link>
            ))}
          </div>
        </section>
      </div>
    </main>
  )
}
