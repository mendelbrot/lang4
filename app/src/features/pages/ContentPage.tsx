import { Link, useParams } from 'react-router'
import { useLexicon } from '../../lib/lexicon'
import { MarkdownRenderer } from '../../components/MarkdownRenderer'

export function ContentPage() {
  const { slug } = useParams<{ slug: string }>()
  const { snapshot, pagesBySlug, loading } = useLexicon()

  const pages = snapshot?.pages ?? []
  const page = slug ? pagesBySlug.get(slug) : undefined
  const idx = page ? pages.findIndex((p) => p.id === page.id) : -1
  const prev = idx > 0 ? pages[idx - 1] : null
  const next = idx >= 0 && idx < pages.length - 1 ? pages[idx + 1] : null

  if (loading && !page) {
    return (
      <main className="app-shell">
        <p className="text-sm opacity-75">loading...</p>
      </main>
    )
  }

  if (!page) {
    return (
      <main className="app-shell space-y-4">
        <Link to="/" className="text-sm">
          home
        </Link>
        <p className="text-error">Page not found.</p>
      </main>
    )
  }

  const navBar = (
    <nav className="flex items-center justify-between gap-3 rounded-[6px] border border-fg px-3 py-2 text-sm">
      <Link to="/">home</Link>
      {prev ? (
        <Link to={`/page/${prev.slug}`}>prev: {prev.title}</Link>
      ) : (
        <span className="opacity-35">prev</span>
      )}
      {next ? (
        <Link to={`/page/${next.slug}`}>next: {next.title}</Link>
      ) : (
        <span className="opacity-35">next</span>
      )}
    </nav>
  )

  return (
    <main className="app-shell">
      <div className="mb-5">{navBar}</div>
      <h1 className="mb-4 pb-1.5 text-[2rem] font-medium border-b border-fg">
        {page.title}
      </h1>
      <MarkdownRenderer source={page.body_md} />
      <div className="mt-8">{navBar}</div>
    </main>
  )
}
