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
import { wordUrl } from '../lib/wordUrl'
import { AmbientBackground } from './AmbientBackground'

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
    wordsBySpelling,
    wordsByCategoryId,
  } = useLexicon()

  useEffect(() => {
    if (!open) return
    const prevHtmlOverflow = document.documentElement.style.overflow
    const prevBodyOverflow = document.body.style.overflow
    document.documentElement.style.overflow = 'hidden'
    document.body.style.overflow = 'hidden'
    const onKeyDown = (e: KeyboardEvent) => {
      if (e.key === 'Escape') setOpen(false)
    }
    window.addEventListener('keydown', onKeyDown)
    return () => {
      document.documentElement.style.overflow = prevHtmlOverflow
      document.body.style.overflow = prevBodyOverflow
      window.removeEventListener('keydown', onKeyDown)
    }
  }, [open])

  function go(to: string) {
    setOpen(false)
    navigate(to)
  }

  let orientation = 'zirkekpemim'
  let upTo: string | null = null
  let prevTo: string | null = null
  let nextTo: string | null = null

  const pageMatch = matchPath('/page/:slug', pathname)
  const catMatch = matchPath('/explore/category/:slug', pathname)
  const groupMatch = matchPath('/explore/group/:slug', pathname)
  const wordMatch = matchPath('/explore/word/:wordKey', pathname)

  if (pageMatch?.params.slug) {
    const pages = snapshot?.pages ?? []
    const current = pagesBySlug.get(pageMatch.params.slug)
    orientation = `page: ${current?.title ?? pageMatch.params.slug}`
    upTo = '/'
    const idx = current ? pages.findIndex((p) => p.id === current.id) : -1
    if (idx > 0) prevTo = `/page/${pages[idx - 1].slug}`
    if (idx >= 0 && idx < pages.length - 1) nextTo = `/page/${pages[idx + 1].slug}`
  } else if (catMatch?.params.slug) {
    const categories = snapshot?.categories ?? []
    const current = categoriesBySlug.get(catMatch.params.slug)
    orientation = `category: ${current?.name ?? catMatch.params.slug}`
    upTo = '/explore'
    const idx = current ? categories.findIndex((c) => c.id === current.id) : -1
    if (idx > 0) prevTo = `/explore/category/${categories[idx - 1].slug}`
    if (idx >= 0 && idx < categories.length - 1) {
      nextTo = `/explore/category/${categories[idx + 1].slug}`
    }
  } else if (groupMatch?.params.slug) {
    const current = groupsBySlug.get(groupMatch.params.slug)
    orientation = `group: ${current?.name ?? groupMatch.params.slug}`
    const parentCat = current ? categoriesById.get(current.category_id) : undefined
    if (parentCat) {
      upTo = `/explore/category/${parentCat.slug}`
      const siblings = groupsByCategoryId.get(parentCat.id) ?? []
      const idx = current ? siblings.findIndex((g) => g.id === current.id) : -1
      if (idx > 0) prevTo = `/explore/group/${siblings[idx - 1].slug}`
      if (idx >= 0 && idx < siblings.length - 1) {
        nextTo = `/explore/group/${siblings[idx + 1].slug}`
      }
    }
  } else if (wordMatch?.params.wordKey) {
    const rawKey = decodeURIComponent(wordMatch.params.wordKey)
    const current = wordsBySpelling.get(rawKey.toLowerCase()) ?? wordsById.get(rawKey)
    orientation = `word: ${current?.spelling ?? current?.definition[0] ?? rawKey}`
    const parentCat = current ? categoriesById.get(current.category_id) : undefined
    if (parentCat) {
      upTo = `/explore/category/${parentCat.slug}`
    }
    const allOrderedWords = (snapshot?.categories ?? []).flatMap(
      (c) => wordsByCategoryId.get(c.id) ?? []
    )
    const idx = current ? allOrderedWords.findIndex((w) => w.id === current.id) : -1
    if (idx > 0) prevTo = wordUrl(allOrderedWords[idx - 1])
    if (idx >= 0 && idx < allOrderedWords.length - 1) nextTo = wordUrl(allOrderedWords[idx + 1])
  } else if (pathname === '/explore') {
    orientation = 'explore'
    upTo = '/'
  } else if (pathname === '/search') {
    orientation = 'search'
    upTo = '/'
  } else if (pathname === '/export') {
    orientation = 'export'
    upTo = '/'
  } else if (pathname === '/signin') {
    orientation = 'sign in'
    upTo = '/'
  } else if (pathname.startsWith('/edit')) {
    orientation = 'edit'
    upTo = '/'
  }

  const squareBtn =
    'place-self-center inline-flex h-16 w-16 max-h-full max-w-full items-center justify-center rounded-[6px] border border-fg cursor-pointer icon-btn nav-btn disabled:border-fg-muted disabled:text-fg-muted disabled:cursor-default'
  const iconClass = 'h-10 w-10'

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
          className="fixed inset-0 z-[1000] bg-bg text-fg flex items-center justify-center p-4 overflow-hidden overscroll-none touch-none"
          role="dialog"
          aria-modal="true"
          aria-label="navigation menu"
        >
          <AmbientBackground />
          {/* 9 rows x 5 columns proportional square-cell grid (0-indexed x=col, y=row) */}
          <div className="nav-menu-grid relative z-10">
            {/* (4,0) theme switcher */}
            <button
              type="button"
              onClick={() => {
                toggleTheme()
                setOpen(false)
              }}
              aria-label="toggle color theme"
              title="theme"
              className={`col-start-5 row-start-1 ${squareBtn}`}
            >
              <SunMoon className={iconClass} />
            </button>

            {/* Row y=1 (all 5 columns combined): nav menu title */}
            <div className="col-start-1 col-span-5 row-start-2 flex items-center justify-center px-2 text-3xl font-semibold truncate">
              nav menu
            </div>

            {/* Row y=2 (all 5 columns combined): orientation heading */}
            <div className="col-start-1 col-span-5 row-start-3 flex flex-col items-center justify-center px-2 font-semibold text-center leading-tight">
              {orientation.includes(': ') ? (
                <>
                  <span>{orientation.slice(0, orientation.indexOf(': ') + 1)}</span>
                  <span className="truncate max-w-full">
                    {orientation.slice(orientation.indexOf(': ') + 2)}
                  </span>
                </>
              ) : (
                <span className="truncate max-w-full">{orientation}</span>
              )}
            </div>

            {/* (1,4) home */}
            <Link
              to="/"
              onClick={() => setOpen(false)}
              aria-label="home"
              title="home"
              className={`col-start-2 row-start-5 ${squareBtn}`}
            >
              <Home className={iconClass} />
            </Link>

            {/* (2,4) explore */}
            <Link
              to="/explore"
              onClick={() => setOpen(false)}
              aria-label="explore"
              title="explore"
              className={`col-start-3 row-start-5 ${squareBtn}`}
            >
              <MapIcon className={iconClass} />
            </Link>

            {/* (3,4) search */}
            <Link
              to="/search"
              onClick={() => setOpen(false)}
              aria-label="search"
              title="search"
              className={`col-start-4 row-start-5 ${squareBtn}`}
            >
              <Search className={iconClass} />
            </Link>

            {/* (2,6) up */}
            <button
              type="button"
              disabled={!upTo}
              onClick={() => upTo && go(upTo)}
              aria-label="up"
              title="up"
              className={`col-start-3 row-start-7 ${squareBtn}`}
            >
              <SquareChevronUp className={iconClass} />
            </button>

            {/* (1,7) prev */}
            <button
              type="button"
              disabled={!prevTo}
              onClick={() => prevTo && go(prevTo)}
              aria-label="previous"
              title="previous"
              className={`col-start-2 row-start-8 ${squareBtn}`}
            >
              <SquareChevronLeft className={iconClass} />
            </button>

            {/* (3,7) next */}
            <button
              type="button"
              disabled={!nextTo}
              onClick={() => nextTo && go(nextTo)}
              aria-label="next"
              title="next"
              className={`col-start-4 row-start-8 ${squareBtn}`}
            >
              <SquareChevronRight className={iconClass} />
            </button>

            {/* (1,8) back */}
            <button
              type="button"
              onClick={() => {
                setOpen(false)
                navigate(-1)
              }}
              aria-label="back"
              title="back"
              className={`col-start-2 row-start-9 ${squareBtn}`}
            >
              <ArrowLeft className={iconClass} />
            </button>

            {/* (2,8) close x */}
            <button
              type="button"
              onClick={() => setOpen(false)}
              aria-label="close navigation"
              title="close"
              className={`col-start-3 row-start-9 ${squareBtn}`}
            >
              <X className={iconClass} />
            </button>

            {/* (3,8) forward */}
            <button
              type="button"
              onClick={() => {
                setOpen(false)
                navigate(1)
              }}
              aria-label="forward"
              title="forward"
              className={`col-start-4 row-start-9 ${squareBtn}`}
            >
              <ArrowRight className={iconClass} />
            </button>
          </div>
        </div>
      )}
    </>
  )
}
