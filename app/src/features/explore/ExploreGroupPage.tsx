import { Link, useParams } from 'react-router'
import { useLexicon } from '../../lib/lexicon'
import { Glyph } from '../../components/Glyph'
import { ExpandableMarkdown } from '../../components/ExpandableMarkdown'
import { PageNav } from '../../components/PageNav'
import { ExploreNavFab } from './ExploreNavFab'

export function ExploreGroupPage() {
  const { slug } = useParams<{ slug: string }>()
  const { groupsBySlug, wordsByGroupId, loading } = useLexicon()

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
      <main className="app-shell space-y-4">
        <Link to="/explore">back to explore</Link>
        <p className="text-error">Group not found.</p>
      </main>
    )
  }

  const words = wordsByGroupId.get(group.id) ?? []

  return (
    <main className="app-shell">
      <PageNav className="mb-5" />
      <h1 className="mb-4 text-[2rem] font-medium">
        group: {group.name}
      </h1>

      {group.description_md.trim() && (
        <ExpandableMarkdown source={group.description_md} className="mb-5" />
      )}

      <div className="flex flex-wrap gap-2.5">
        {words.map((w) => (
          <Link
            key={w.id}
            to={`/explore/word/${w.id}`}
            className="flex flex-col items-center w-[84px] rounded-[6px] border border-fg p-1.5 text-center surface-hover"
          >
            {w.spelling ? (
              <Glyph spelling={w.spelling} className="w-[52px] h-[52px]" />
            ) : (
              <span className="flex w-[52px] h-[52px] items-center justify-center text-sm text-fg-muted">
                —
              </span>
            )}
            <span className="mt-1.5 font-mono text-sm font-bold leading-tight">
              {w.spelling ?? '—'}
            </span>
            <span className="mt-0.5 text-[0.72rem] leading-tight break-words">
              {w.definition[0] ?? ''}
            </span>
          </Link>
        ))}
      </div>

      <PageNav className="mt-8" />
      <ExploreNavFab context={{ kind: 'group', groupId: group.id }} />
    </main>
  )
}
