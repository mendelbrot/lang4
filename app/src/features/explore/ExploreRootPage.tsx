import { Link } from 'react-router'
import { useLexicon } from '../../lib/lexicon'

export function ExploreRootPage() {
  const { snapshot, loading, error } = useLexicon()
  const categories = snapshot?.categories ?? []
  const functionCats = categories.filter((c) => c.type === 'function')
  const contentCats = categories.filter((c) => c.type === 'content')
  const groups = snapshot?.groups ?? []

  return (
    <main className="app-shell">
      <h1 className="mb-4 text-3xl font-semibold">explore</h1>

      {loading && <p className="text-sm text-fg-muted">loading...</p>}
      {error && (
        <div className="mb-4 rounded-[6px] border border-error p-3 text-sm text-error">
          {error}
        </div>
      )}

      <div className="space-y-6">
        {functionCats.length > 0 && (
          <section className="space-y-2.5">
            <h2 className="text-sm tracking-wider">function-primary word categories</h2>
            <div className="grid grid-cols-3 gap-3">
              {functionCats.map((cat) => (
                <Link
                  key={cat.id}
                  to={`/explore/category/${cat.slug}`}
                  className="min-w-0 rounded-[6px] border border-fg bg-bg px-3 py-2.5 text-sm font-semibold truncate surface-hover"
                >
                  {cat.name}
                </Link>
              ))}
            </div>
          </section>
        )}

        {contentCats.length > 0 && (
          <section className="space-y-2.5">
            <h2 className="text-sm tracking-wider">content-primary word categories</h2>
            <div className="grid grid-cols-3 gap-3">
              {contentCats.map((cat) => (
                <Link
                  key={cat.id}
                  to={`/explore/category/${cat.slug}`}
                  className="min-w-0 rounded-[6px] border border-fg bg-bg px-3 py-2.5 text-sm font-semibold truncate surface-hover"
                >
                  {cat.name}
                </Link>
              ))}
            </div>
          </section>
        )}

        {groups.length > 0 && (
          <section className="space-y-2.5">
            <h2 className="text-sm tracking-wider">word groups</h2>
            <div className="grid grid-cols-3 gap-3">
              {groups.map((g) => (
                <Link
                  key={g.id}
                  to={`/explore/group/${g.slug}`}
                  className="min-w-0 rounded-[6px] border border-fg bg-bg px-3 py-2.5 text-sm font-semibold truncate surface-hover"
                >
                  {g.name}
                </Link>
              ))}
            </div>
          </section>
        )}
      </div>
    </main>
  )
}
