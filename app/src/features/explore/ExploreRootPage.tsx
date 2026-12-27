import { Link } from 'react-router'
import { useLexicon } from '../../lib/lexicon'
import { ExploreNavFab } from './ExploreNavFab'

export function ExploreRootPage() {
  const { snapshot, groupsByCategoryId, wordsByCategoryId, loading, error } = useLexicon()
  const categories = snapshot?.categories ?? []

  return (
    <main className="app-shell">
      <h1 className="mb-4 pb-1.5 text-[2rem] font-medium border-b border-fg">
        explore
      </h1>

      {loading && <p className="text-sm opacity-75">loading...</p>}
      {error && (
        <div className="mb-4 rounded-[6px] border border-error p-3 text-sm text-error">
          {error}
        </div>
      )}

      <div className="space-y-4">
        {categories.map((cat) => {
          const groups = groupsByCategoryId.get(cat.id) ?? []
          const words = wordsByCategoryId.get(cat.id) ?? []

          return (
            <section
              key={cat.id}
              className="rounded-[6px] border border-fg overflow-hidden"
            >
              <div className="flex items-center justify-between gap-3 border-b border-fg px-3 py-2.5">
                <div className="flex items-baseline gap-2.5 min-w-0">
                  <h2 className="text-base font-semibold truncate">{cat.name}</h2>
                  <span className="font-mono text-xs opacity-75">{cat.shape}</span>
                </div>
                <Link
                  to={`/explore/category/${cat.slug}`}
                  className="shrink-0 rounded-[6px] border border-fg px-2.5 py-1 text-xs font-semibold no-underline invert-hover"
                >
                  all words ({words.length})
                </Link>
              </div>

              {groups.length > 0 && (
                <div className="px-3 py-2.5 flex flex-wrap gap-2">
                  {groups.map((g) => (
                    <Link
                      key={g.id}
                      to={`/explore/group/${g.slug}`}
                      className="rounded-[6px] border border-fg px-2.5 py-1 text-sm no-underline invert-hover"
                    >
                      {g.name}
                    </Link>
                  ))}
                </div>
              )}
            </section>
          )
        })}
      </div>

      <ExploreNavFab context={{ kind: 'root' }} />
    </main>
  )
}
