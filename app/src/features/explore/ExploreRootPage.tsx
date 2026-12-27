import { Link } from 'react-router'
import { ArrowRight } from 'lucide-react'
import { useLexicon } from '../../lib/lexicon'
import { PageNav } from '../../components/PageNav'
import { ExploreNavFab } from './ExploreNavFab'

export function ExploreRootPage() {
  const { snapshot, groupsByCategoryId, loading, error } = useLexicon()
  const categories = snapshot?.categories ?? []

  return (
    <main className="app-shell">
      <PageNav className="mb-5" />
      <h1 className="mb-4 pb-1.5 text-[2rem] font-medium border-b border-fg">
        explore
      </h1>

      {loading && <p className="text-sm text-fg-muted">loading...</p>}
      {error && (
        <div className="mb-4 rounded-[6px] border border-error p-3 text-sm text-error">
          {error}
        </div>
      )}

      <div className="space-y-4">
        {categories.map((cat) => {
          const groups = groupsByCategoryId.get(cat.id) ?? []

          return (
            <section
              key={cat.id}
              className="rounded-[6px] border border-fg overflow-hidden"
            >
              <Link
                to={`/explore/category/${cat.slug}`}
                className={`flex items-center justify-between gap-3 px-3 py-2.5 surface-hover ${
                  groups.length > 0 ? 'border-b border-fg' : ''
                }`}
              >
                <h2 className="text-base font-semibold truncate">{cat.name}</h2>
                <ArrowRight className="h-4 w-4 shrink-0" aria-hidden="true" />
              </Link>

              {groups.length > 0 && (
                <div className="px-3 py-2.5 flex flex-wrap gap-2">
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
              )}
            </section>
          )
        })}
      </div>

      <PageNav className="mt-8" />
      <ExploreNavFab context={{ kind: 'root' }} />
    </main>
  )
}
