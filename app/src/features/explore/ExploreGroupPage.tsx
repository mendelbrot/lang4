import { Link, useParams } from 'react-router'
import { useLexicon } from '../../lib/lexicon'
import { wordUrl } from '../../lib/wordUrl'
import { Glyph } from '../../components/Glyph'
import { ExpandableMarkdown } from '../../components/ExpandableMarkdown'
import { ExampleCard } from '../../components/ExampleCard'
import type { Tables } from '../../lib/database.types'

export function ExploreGroupPage() {
  const { slug } = useParams<{ slug: string }>()
  const {
    groupsBySlug,
    categoriesById,
    wordsByGroupId,
    examplesByGroupId,
    loading,
  } = useLexicon()

  const group = slug ? groupsBySlug.get(slug) : undefined

  if (loading && !group) {
    return (
      <main className="app-shell">
        <p className="text-sm text-fg-muted">loading...</p>
      </main>
    )
  }

  if (!group) {
    return (
      <main className="app-shell">
        <p className="text-error">group not found.</p>
      </main>
    )
  }

  const parentCat = categoriesById.get(group.category_id)
  const words = wordsByGroupId.get(group.id) ?? []
  const examples = examplesByGroupId.get(group.id) ?? []
  const hasBody = Boolean(group.description.trim() || group.expanded_md.trim())

  // Partition words by their category, ordered by category.sort_order
  const wordsByCat = new Map<string, { category: Tables<'categories'>; words: Tables<'words'>[] }>()
  for (const w of words) {
    const cat = categoriesById.get(w.category_id)
    if (!cat) continue
    let bucket = wordsByCat.get(cat.id)
    if (!bucket) {
      bucket = { category: cat, words: [] }
      wordsByCat.set(cat.id, bucket)
    }
    bucket.words.push(w)
  }
  const categoryBuckets = Array.from(wordsByCat.values()).sort(
    (a, b) =>
      a.category.sort_order - b.category.sort_order ||
      a.category.name.localeCompare(b.category.name)
  )

  return (
    <main className="app-shell">
      <div className="space-y-6">
        {/* Structured group info box */}
        <section className="rounded-[6px] border border-fg overflow-hidden">
          <div
            className={`grid grid-cols-[1fr_auto] items-stretch ${
              hasBody ? 'border-b border-fg' : ''
            }`}
          >
            <div className="flex items-center px-3 py-2 font-semibold border-r border-fg">
              group: {group.name}
            </div>
            {parentCat ? (
              <Link
                to={`/explore/category/${parentCat.slug}`}
                className="flex items-center px-3 py-2 font-mono text-sm surface-hover"
              >
                {parentCat.name}
              </Link>
            ) : (
              <div className="flex items-center px-3 py-2 font-mono text-sm" />
            )}
          </div>

          {group.description.trim() && (
            <div className="px-3 py-2.5 text-sm">{group.description}</div>
          )}

          {group.expanded_md.trim() && (
            <div className={group.description.trim() ? 'border-t border-fg' : ''}>
              <ExpandableMarkdown source={group.expanded_md} framed={false} />
            </div>
          )}
        </section>

        {/* Words grouped in boxes by category */}
        <section className="space-y-3">
          <h2 className="text-sm font-mono tracking-wider">words</h2>
          {categoryBuckets.map(({ category, words: catWords }) => (
            <div
              key={category.id}
              className="rounded-[6px] border border-fg overflow-hidden"
            >
              <Link
                to={`/explore/category/${category.slug}`}
                className="block border-b border-fg px-3 py-2 text-sm font-semibold surface-hover"
              >
                {category.name}
              </Link>
              <div className="p-2.5 grid grid-cols-[repeat(auto-fill,minmax(84px,1fr))] gap-2.5">
                {catWords.map((w) => (
                  <Link
                    key={w.id}
                    to={wordUrl(w)}
                    className="flex flex-col items-center rounded-[6px] border border-fg p-1.5 text-center surface-hover"
                  >
                    {w.spelling ? (
                      <Glyph spelling={w.spelling} className="w-[52px] h-[52px]" />
                    ) : (
                      <span className="block w-[52px] h-[52px]" />
                    )}
                    <span className="mt-1.5 min-h-[1.2em] font-mono text-sm font-bold leading-tight">
                      {w.spelling ?? ''}
                    </span>
                    <span className="mt-0.5 text-[0.72rem] leading-tight break-words">
                      {w.definition[0] ?? ''}
                    </span>
                  </Link>
                ))}
              </div>
            </div>
          ))}
        </section>

        {/* Examples belonging to this group */}
        {examples.length > 0 && (
          <section className="space-y-2.5">
            <h2 className="text-sm font-mono tracking-wider">examples</h2>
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
