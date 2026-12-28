import { useParams } from 'react-router'
import { useLexicon } from '../../lib/lexicon'
import { MarkdownRenderer } from '../../components/MarkdownRenderer'

export function ContentPage() {
  const { slug } = useParams<{ slug: string }>()
  const { pagesBySlug, loading } = useLexicon()

  const page = slug ? pagesBySlug.get(slug) : undefined

  if (loading && !page) {
    return (
      <main className="app-shell">
        <p className="text-sm text-fg-muted">loading...</p>
      </main>
    )
  }

  if (!page) {
    return (
      <main className="app-shell">
        <p className="text-error">page not found.</p>
      </main>
    )
  }

  return (
    <main className="app-shell">
      <h1 className="mb-4 text-[2rem] font-medium">{page.title}</h1>
      <MarkdownRenderer source={page.body_md} />
    </main>
  )
}
