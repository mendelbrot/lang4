import { Link, useParams } from 'react-router'
import { useLexicon } from '../../lib/lexicon'
import { Glyph } from '../../components/Glyph'
import { MarkdownRenderer } from '../../components/MarkdownRenderer'
import { ExploreNavFab } from './ExploreNavFab'

export function ExploreGroupPage() {
  const { slug } = useParams<{ slug: string }>()
  const { groupsBySlug, categoriesById, wordsByGroupId, loading } = useLexicon()

  const group = slug ? groupsBySlug.get(slug) : undefined

  if (loading && !group) {
    return (
      <main className="app-shell">
        <p className="text-sm opacity-75">loading...</p>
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

  const parentCat = categoriesById.get(group.category_id)
  const words = wordsByGroupId.get(group.id) ?? []

  return (
    <main className="app-shell">
      <div className="mb-1 flex items-baseline justify-between gap-2 text-xs font-mono opacity-75">
        <span>
          group
          {parentCat && (
            <>
              {' · '}
              <Link to={`/explore/category/${parentCat.slug}`}>{parentCat.name}</Link>
            </>
          )}
        </span>
        <span>{words.length} words</span>
      </div>
      <h1 className="mb-4 pb-1.5 text-[2rem] font-medium border-b border-fg">
        {group.name}
      </h1>

      {group.description_md.trim() && (
        <div className="mb-5 rounded-[6px] border border-fg px-3.5 py-3">
          <MarkdownRenderer source={group.description_md} />
        </div>
      )}

      <div className="flex flex-wrap gap-2.5">
        {words.map((w) => (
          <Link
            key={w.id}
            to={`/explore/word/${w.id}`}
            className="flex flex-col items-center w-[84px] rounded-[6px] border border-fg p-1.5 text-center no-underline invert-hover"
          >
            {w.spelling ? (
              <Glyph spelling={w.spelling} className="w-[52px] h-[52px]" />
            ) : (
              <span className="flex w-[52px] h-[52px] items-center justify-center text-sm opacity-50">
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

      <ExploreNavFab context={{ kind: 'group', groupId: group.id }} />
    </main>
  )
}
