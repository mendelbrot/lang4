import { useState } from 'react'
import { Link } from 'react-router'
import { Maximize2, Minimize2 } from 'lucide-react'
import { useLexicon } from '../../lib/lexicon'
import { InteractiveGlyph } from '../../components/InteractiveGlyph'
import type { Tables } from '../../lib/database.types'

export function ExploreRootPage() {
  const {
    snapshot,
    wordsByCategoryId,
    wordsByGroupId,
    loading,
    error,
  } = useLexicon()
  const [maximized, setMaximized] = useState(false)
  const [openKey, setOpenKey] = useState<string | null>(null)

  const categories = snapshot?.categories ?? []
  const functionCats = categories.filter((c) => c.type === 'function')
  const contentCats = categories.filter((c) => c.type === 'content')
  const groups = snapshot?.groups ?? []

  function renderGlyphStrip(prefix: string, words: Tables<'words'>[]) {
    if (words.length === 0) return null
    return (
      <div className="flex flex-wrap gap-1.5 pt-1.5">
        {words.map((w) => {
          const key = `${prefix}:${w.id}`
          return (
            <InteractiveGlyph
              key={key}
              word={w}
              glyphClassName="w-8 h-8"
              open={openKey === key}
              onToggle={() => setOpenKey(openKey === key ? null : key)}
              onClose={() => setOpenKey((cur) => (cur === key ? null : cur))}
            />
          )
        })}
      </div>
    )
  }

  return (
    <main className="app-shell">
      <div className="mb-4 flex items-center justify-between gap-3">
        <h1 className="text-3xl font-semibold">explore</h1>
        <button
          type="button"
          onClick={() => {
            setOpenKey(null)
            setMaximized((prev) => !prev)
          }}
          aria-label={maximized ? 'minimize view' : 'maximize view'}
          title={maximized ? 'minimize' : 'maximize'}
          className="inline-flex h-10 w-10 items-center justify-center cursor-pointer icon-btn"
        >
          {maximized ? (
            <Minimize2 className="h-5 w-5" />
          ) : (
            <Maximize2 className="h-5 w-5" />
          )}
        </button>
      </div>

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
            {maximized ? (
              <div className="space-y-4">
                {functionCats.map((cat) => (
                  <div key={cat.id}>
                    <Link
                      to={`/explore/category/${cat.slug}`}
                      className="inline-block rounded-[6px] border border-fg bg-bg px-3 py-1.5 text-sm font-semibold surface-hover"
                    >
                      {cat.name}
                    </Link>
                    {renderGlyphStrip(`cat:${cat.id}`, wordsByCategoryId.get(cat.id) ?? [])}
                  </div>
                ))}
              </div>
            ) : (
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
            )}
          </section>
        )}

        {contentCats.length > 0 && (
          <section className="space-y-2.5">
            <h2 className="text-sm tracking-wider">content-primary word categories</h2>
            {maximized ? (
              <div className="space-y-4">
                {contentCats.map((cat) => (
                  <div key={cat.id}>
                    <Link
                      to={`/explore/category/${cat.slug}`}
                      className="inline-block rounded-[6px] border border-fg bg-bg px-3 py-1.5 text-sm font-semibold surface-hover"
                    >
                      {cat.name}
                    </Link>
                    {renderGlyphStrip(`cat:${cat.id}`, wordsByCategoryId.get(cat.id) ?? [])}
                  </div>
                ))}
              </div>
            ) : (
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
            )}
          </section>
        )}

        {groups.length > 0 && (
          <section className="space-y-2.5">
            <h2 className="text-sm tracking-wider">word groups</h2>
            {maximized ? (
              <div className="space-y-4">
                {groups.map((g) => (
                  <div key={g.id}>
                    <Link
                      to={`/explore/group/${g.slug}`}
                      className="inline-block rounded-[6px] border border-fg bg-bg px-3 py-1.5 text-sm font-semibold surface-hover"
                    >
                      {g.name}
                    </Link>
                    {renderGlyphStrip(`grp:${g.id}`, wordsByGroupId.get(g.id) ?? [])}
                  </div>
                ))}
              </div>
            ) : (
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
            )}
          </section>
        )}
      </div>
    </main>
  )
}
