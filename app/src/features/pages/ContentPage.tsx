import { Link, useParams } from 'react-router'
import { useLexicon } from '../../lib/lexicon'
import { MarkdownRenderer } from '../../components/MarkdownRenderer'
import { PageNav } from '../../components/PageNav'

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
        <PageNav className="mb-5" />
        <p className="text-sm text-fg-muted">loading...</p>
      </main>
    )
  }

  if (!page) {
    return (
      <main className="app-shell space-y-4">
        <PageNav />
        <p className="text-error">Page not found.</p>
        <Link to="/" className="text-link text-[0.95rem]">
          return home
        </Link>
      </main>
    )
  }

  const prevLink = prev ? { to: `/page/${prev.slug}`, label: prev.title } : null
  const nextLink = next ? { to: `/page/${next.slug}`, label: next.title } : null

  return (
    <main className="app-shell">
      <PageNav showPrevNext prev={prevLink} next={nextLink} className="mb-5" />
      <h1 className="mb-4 pb-1.5 text-[2rem] font-medium border-b border-fg">
        {page.title}
      </h1>
      <MarkdownRenderer source={page.body_md} />
      <PageNav showPrevNext prev={prevLink} next={nextLink} className="mt-8" />
    </main>
  )
}
