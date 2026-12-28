import { useEffect, useState } from 'react'
import { Link, matchPath, useLocation, useNavigate } from 'react-router'
import {
  ArrowLeft,
  ArrowRight,
  Home,
  Map as MapIcon,
  Search,
  SquareChevronLeft,
  SquareChevronRight,
  SquareChevronUp,
  SunMoon,
  X,
} from 'lucide-react'
import { useLexicon } from '../lib/lexicon'
import { useTheme } from '../lib/theme'

interface NavTarget {
  to: string
  label: string
}

export function GlobalNavFab() {
  const [open, setOpen] = useState(false)
  const navigate = useNavigate()
  const { pathname } = useLocation()
  const { toggleTheme } = useTheme()
  const {
    snapshot,
    pagesBySlug,
    categoriesById,
    categoriesBySlug,
    groupsBySlug,
    groupsByCategoryId,
    wordsById,
    wordsByCategoryId,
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

  let upTarget: NavTarget | null = null
  let prevTarget: NavTarget | null = null
  let nextTarget: NavTarget | null = null

  const pageMatch = matchPath('/page/:slug', pathname)
  const catMatch = matchPath('/explore/category/:slug', pathname)
  const groupMatch = matchPath('/explore/group/:slug', pathname)
  const wordMatch = matchPath('/explore/word/:id', pathname)

  if (pageMatch?.params.slug) {
    upTarget = { to: '/', label: 'home' }
    const pages = snapshot?.pages ?? []
    const current = pagesBySlug.get(pageMatch.params.slug)
    const idx = current ? pages.findIndex((p) => p.id === current.id) : -1
    if (idx > 0) {
      prevTarget = { to: `/page/${pages[idx - 1].slug}`, label: `page: ${pages[idx - 1].title}` }
    }
    if (idx >= 0 && idx < pages.length - 1) {
      nextTarget = { to: `/page/${pages[idx + 1].slug}`, label: `page: ${pages[idx + 1].title}` }
    }
  } else if (catMatch?.params.slug) {
    upTarget = { to: '/explore', label: 'explore' }
    const categories = snapshot?.categories ?? []
    const current = categoriesBySlug.get(catMatch.params.slug)
    const idx = current ? categories.findIndex((c) => c.id === current.id) : -1
    if (idx > 0) {
      prevTarget = {
        to: `/explore/category/${categories[idx - 1].slug}`,
        label: `category: ${categories[idx - 1].name}`,
      }
    }
    if (idx >= 0 && idx < categories.length - 1) {
      nextTarget = {
        to: `/explore/category/${categories[idx + 1].slug}`,
        label: `category: ${categories[idx + 1].name}`,
      }
    }
  } else if (groupMatch?.params.slug) {
    const current = groupsBySlug.get(groupMatch.params.slug)
    const parentCat = current ? categoriesById.get(current.category_id) : undefined
    if (parentCat) {
      upTarget = {
        to: `/explore/category/${parentCat.slug}`,
        label: `category: ${parentCat.name}`,
      }
      const siblings = groupsByCategoryId.get(parentCat.id) ?? []
      const idx = current ? siblings.findIndex((g) => g.id === current.id) : -1
      if (idx > 0) {
        prevTarget = {
          to: `/explore/group/${siblings[idx - 1].slug}`,
          label: `group: ${siblings[idx - 1].name}`,
        }
      }
      if (idx >= 0 && idx < siblings.length - 1) {
        nextTarget = {
          to: `/explore/group/${siblings[idx + 1].slug}`,
          label: `group: ${siblings[idx + 1].name}`,
        }
      }
    }
  } else if (wordMatch?.params.id) {
    const current = wordsById.get(wordMatch.params.id)
    const parentCat = current ? categoriesById.get(current.category_id) : undefined
    if (parentCat) {
      upTarget = {
        to: `/explore/category/${parentCat.slug}`,
        label: `category: ${parentCat.name}`,
      }
      const siblings = wordsByCategoryId.get(parentCat.id) ?? []
      const idx = current ? siblings.findIndex((w) => w.id === current.id) : -1
      if (idx > 0) {
        const w = siblings[idx - 1]
        prevTarget = {
          to: `/explore/word/${w.id}`,
          label: `word: ${w.spelling ?? w.definition[0] ?? ''}`,
        }
      }
      if (idx >= 0 && idx < siblings.length - 1) {
        const w = siblings[idx + 1]
        nextTarget = {
          to: `/explore/word/${w.id}`,
          label: `word: ${w.spelling ?? w.definition[0] ?? ''}`,
        }
      }
    }
  } else if (pathname !== '/') {
    upTarget = { to: '/', label: 'home' }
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
        aria-label="open navigation menu"
      />

      {open && (
        <div
          className="fixed inset-0 z-[1000] bg-bg text-fg flex justify-center overflow-hidden"
          role="dialog"
          aria-modal="true"
          aria-label="navigation menu"
        >
          <div className="w-full max-w-[625px] h-[100dvh] flex flex-col justify-between px-4 py-4">
            {/* Top row: close on right */}
            <div className="flex items-center justify-end gap-2">
              <button
                type="button"
                onClick={() => setOpen(false)}
                aria-label="close navigation"
                title="close"
                className="inline-flex h-12 w-12 items-center justify-center rounded-[6px] border border-fg cursor-pointer icon-btn"
              >
                <X className="h-5 w-5" />
              </button>
            </div>

            {/* Middle: vertically centered directional stack */}
            <div className="flex flex-col gap-2.5">
              <button
                type="button"
                disabled={!upTarget}
                onClick={() => upTarget && go(upTarget.to)}
                className="flex items-center gap-3 rounded-[6px] border border-fg px-3.5 py-3 text-left text-sm cursor-pointer surface-hover disabled:border-fg-muted disabled:text-fg-muted disabled:cursor-default disabled:hover:bg-transparent"
              >
                <SquareChevronUp className="h-5 w-5 shrink-0" />
                <span className="truncate">{upTarget?.label ?? ''}</span>
              </button>

              <button
                type="button"
                disabled={!prevTarget}
                onClick={() => prevTarget && go(prevTarget.to)}
                className="flex items-center gap-3 rounded-[6px] border border-fg px-3.5 py-3 text-left text-sm cursor-pointer surface-hover disabled:border-fg-muted disabled:text-fg-muted disabled:cursor-default disabled:hover:bg-transparent"
              >
                <SquareChevronLeft className="h-5 w-5 shrink-0" />
                <span className="truncate">{prevTarget?.label ?? ''}</span>
              </button>

              <button
                type="button"
                disabled={!nextTarget}
                onClick={() => nextTarget && go(nextTarget.to)}
                className="flex items-center gap-3 rounded-[6px] border border-fg px-3.5 py-3 text-left text-sm cursor-pointer surface-hover disabled:border-fg-muted disabled:text-fg-muted disabled:cursor-default disabled:hover:bg-transparent"
              >
                <SquareChevronRight className="h-5 w-5 shrink-0" />
                <span className="truncate">{nextTarget?.label ?? ''}</span>
              </button>
            </div>

            {/* Bottom nav row: nav buttons left, theme toggle right */}
            <div className="flex items-center justify-between gap-2 pb-2">
              <div className="flex items-center gap-2">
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
                  aria-label="explore"
                  title="explore"
                  className="inline-flex h-12 w-12 items-center justify-center rounded-[6px] border border-fg icon-btn"
                >
                  <MapIcon className="h-5 w-5" />
                </Link>
                <Link
                  to="/search"
                  onClick={() => setOpen(false)}
                  aria-label="search"
                  title="search"
                  className="inline-flex h-12 w-12 items-center justify-center rounded-[6px] border border-fg icon-btn"
                >
                  <Search className="h-5 w-5" />
                </Link>
              </div>
              <button
                type="button"
                onClick={toggleTheme}
                aria-label="toggle color theme"
                title="theme"
                className="inline-flex h-12 w-12 items-center justify-center rounded-[6px] border border-fg cursor-pointer icon-btn"
              >
                <SunMoon className="h-5 w-5" />
              </button>
            </div>
          </div>
        </div>
      )}
    </>
  )
}
