import { useEffect, useState } from 'react'
import { Link, useNavigate } from 'react-router'
import { ArrowLeft, ArrowRight, Home, X } from 'lucide-react'
import { useLexicon } from '../../lib/lexicon'

export type ExploreContext =
  | { kind: 'root' }
  | { kind: 'category'; categoryId: string }
  | { kind: 'group'; groupId: string }
  | { kind: 'word'; wordId: string }

interface ExploreNavFabProps {
  context: ExploreContext
}

export function ExploreNavFab({ context }: ExploreNavFabProps) {
  const [open, setOpen] = useState(false)
  const navigate = useNavigate()
  const {
    snapshot,
    categoriesById,
    groupsById,
    groupsByCategoryId,
    wordsById,
    groupsByWordId,
    relationsByWordId,
  } = useLexicon()

  useEffect(() => {
    if (!open) return
    const onKeyDown = (e: KeyboardEvent) => {
      if (e.key === 'Escape') setOpen(false)
    }
    window.addEventListener('keydown', onKeyDown)
    return () => window.removeEventListener('keydown', onKeyDown)
  }, [open])

  function go(to: string) {
    setOpen(false)
    navigate(to)
  }

  const categories = snapshot?.categories ?? []

  let contextSection: React.ReactNode = null

  if (context.kind === 'root') {
    contextSection = (
      <div className="flex flex-col min-h-0">
        <h3 className="mb-2 text-base font-semibold">categories</h3>
        <div className="border-t border-fg overflow-y-auto pt-2 grid grid-cols-2 sm:grid-cols-3 gap-2">
          {categories.map((c) => (
            <button
              key={c.id}
              type="button"
              onClick={() => go(`/explore/category/${c.slug}`)}
              className="rounded-[6px] border border-fg px-2.5 py-2 text-left text-sm cursor-pointer surface-hover"
            >
              {c.name}
            </button>
          ))}
        </div>
      </div>
    )
  } else if (context.kind === 'category') {
    const cat = categoriesById.get(context.categoryId)
    const idx = categories.findIndex((c) => c.id === context.categoryId)
    const prevCat = idx > 0 ? categories[idx - 1] : null
    const nextCat = idx >= 0 && idx < categories.length - 1 ? categories[idx + 1] : null
    const catGroups = groupsByCategoryId.get(context.categoryId) ?? []
    contextSection = (
      <div className="space-y-4">
        <div className="flex flex-wrap gap-2">
          {prevCat && (
            <button
              type="button"
              onClick={() => go(`/explore/category/${prevCat.slug}`)}
              className="rounded-[6px] border border-fg px-3 py-2 text-sm cursor-pointer surface-hover"
            >
              prev: {prevCat.name}
            </button>
          )}
          {nextCat && (
            <button
              type="button"
              onClick={() => go(`/explore/category/${nextCat.slug}`)}
              className="rounded-[6px] border border-fg px-3 py-2 text-sm cursor-pointer surface-hover"
            >
              next: {nextCat.name}
            </button>
          )}
        </div>
        {catGroups.length > 0 && (
          <div>
            <h3 className="mb-2 text-base font-semibold">
              groups in {cat?.name ?? 'category'}
            </h3>
            <div className="border-t border-fg pt-2 grid grid-cols-2 sm:grid-cols-3 gap-2">
              {catGroups.map((g) => (
                <button
                  key={g.id}
                  type="button"
                  onClick={() => go(`/explore/group/${g.slug}`)}
                  className="rounded-[6px] border border-fg px-2.5 py-2 text-left text-sm cursor-pointer surface-hover"
                >
                  {g.name}
                </button>
              ))}
            </div>
          </div>
        )}
      </div>
    )
  } else if (context.kind === 'group') {
    const group = groupsById.get(context.groupId)
    const parentCat = group ? categoriesById.get(group.category_id) : undefined
    const siblings = parentCat ? groupsByCategoryId.get(parentCat.id) ?? [] : []
    contextSection = (
      <div className="space-y-4">
        {parentCat && (
          <div>
            <h3 className="mb-2 text-base font-semibold">category</h3>
            <button
              type="button"
              onClick={() => go(`/explore/category/${parentCat.slug}`)}
              className="rounded-[6px] border border-fg px-3 py-2 text-sm cursor-pointer surface-hover"
            >
              all words in {parentCat.name}
            </button>
          </div>
        )}
        {siblings.length > 1 && (
          <div>
            <h3 className="mb-2 text-base font-semibold">sibling groups</h3>
            <div className="border-t border-fg pt-2 grid grid-cols-2 sm:grid-cols-3 gap-2">
              {siblings.map((g) => (
                <button
                  key={g.id}
                  type="button"
                  onClick={() => go(`/explore/group/${g.slug}`)}
                  className={`rounded-[6px] border border-fg px-2.5 py-2 text-left text-sm cursor-pointer surface-hover ${
                    g.id === context.groupId ? 'surface-active font-semibold' : ''
                  }`}
                >
                  {g.name}
                </button>
              ))}
            </div>
          </div>
        )}
      </div>
    )
  } else if (context.kind === 'word') {
    const word = wordsById.get(context.wordId)
    const cat = word ? categoriesById.get(word.category_id) : undefined
    const groups = groupsByWordId.get(context.wordId) ?? []
    const rels = relationsByWordId.get(context.wordId) ?? []
    contextSection = (
      <div className="space-y-4 overflow-y-auto min-h-0">
        {cat && (
          <div>
            <h3 className="mb-2 text-base font-semibold">category</h3>
            <button
              type="button"
              onClick={() => go(`/explore/category/${cat.slug}`)}
              className="rounded-[6px] border border-fg px-3 py-2 text-sm cursor-pointer surface-hover"
            >
              {cat.name}
            </button>
          </div>
        )}
        {groups.length > 0 && (
          <div>
            <h3 className="mb-2 text-base font-semibold">groups</h3>
            <div className="flex flex-wrap gap-2">
              {groups.map((g) => (
                <button
                  key={g.id}
                  type="button"
                  onClick={() => go(`/explore/group/${g.slug}`)}
                  className="rounded-[6px] border border-fg px-3 py-2 text-sm cursor-pointer surface-hover"
                >
                  {g.name}
                </button>
              ))}
            </div>
          </div>
        )}
        {rels.length > 0 && (
          <div>
            <h3 className="mb-2 text-base font-semibold">related words</h3>
            <div className="flex flex-wrap gap-2">
              {rels.map((r) => (
                <button
                  key={`${r.relation.id}-${r.direction}`}
                  type="button"
                  onClick={() => go(`/explore/word/${r.otherWord.id}`)}
                  className="rounded-[6px] border border-fg px-3 py-1.5 text-sm cursor-pointer surface-hover"
                >
                  <span>{r.label}: </span>
                  <span className="font-mono font-bold">
                    {r.otherWord.spelling ?? r.otherWord.definition[0] ?? '—'}
                  </span>
                </button>
              ))}
            </div>
          </div>
        )}
      </div>
    )
  }

  return (
    <>
      <button
        type="button"
        onClick={(e) => {
          setOpen(true)
          e.currentTarget.blur()
        }}
        className="fab-circle fab-explore-nav"
        aria-label="open explore navigation"
      />

      {open && (
        <div
          className="fixed inset-0 z-[1000] bg-bg text-fg flex justify-center overflow-hidden"
          role="dialog"
          aria-modal="true"
          aria-label="explore navigation"
        >
          <div className="relative w-full max-w-[625px] h-[100dvh] flex flex-col px-4 pt-20 pb-8 gap-6">
            {/* Top-left core nav: back, forward, home, explore */}
            <div className="fixed top-4 left-[max(16px,calc((100%-625px)/2+16px))] flex items-center gap-2">
              <button
                type="button"
                onClick={() => {
                  setOpen(false)
                  navigate(-1)
                }}
                aria-label="back"
                title="back"
                className="inline-flex h-12 w-12 items-center justify-center rounded-[6px] border border-fg cursor-pointer icon-btn"
              >
                <ArrowLeft className="h-5 w-5" />
              </button>
              <button
                type="button"
                onClick={() => {
                  setOpen(false)
                  navigate(1)
                }}
                aria-label="forward"
                title="forward"
                className="inline-flex h-12 w-12 items-center justify-center rounded-[6px] border border-fg cursor-pointer icon-btn"
              >
                <ArrowRight className="h-5 w-5" />
              </button>
              <Link
                to="/"
                onClick={() => setOpen(false)}
                aria-label="home"
                title="home"
                className="inline-flex h-12 w-12 items-center justify-center rounded-[6px] border border-fg icon-btn"
              >
                <Home className="h-5 w-5" />
              </Link>
              <Link
                to="/explore"
                onClick={() => setOpen(false)}
                className="inline-flex h-12 items-center rounded-[6px] border border-fg bg-bg px-3.5 text-sm surface-hover"
              >
                explore
              </Link>
            </div>

            {/* Top-right close */}
            <button
              type="button"
              onClick={() => setOpen(false)}
              className="fixed top-4 right-[max(16px,calc((100%-625px)/2+16px))] inline-flex w-12 h-12 items-center justify-center rounded-[6px] border border-fg cursor-pointer icon-btn"
              aria-label="close navigation"
            >
              <X className="h-5 w-5" />
            </button>

            {contextSection}
          </div>
        </div>
      )}
    </>
  )
}
