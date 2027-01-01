import { useEffect, useState } from 'react'
import { matchPath, useLocation, useNavigate } from 'react-router'
import { Pencil, Plus, X } from 'lucide-react'
import { useAuth } from '../features/auth/AuthContext'
import { useLexicon } from '../lib/lexicon'

export function EditorFabs() {
  const { isEditor } = useAuth()
  const { pathname } = useLocation()
  const navigate = useNavigate()
  const { categoriesBySlug, groupsBySlug, wordsById, wordsBySpelling, pagesBySlug } = useLexicon()
  const [addOpen, setAddOpen] = useState(false)

  useEffect(() => {
    if (!addOpen) return
    const prevHtmlOverflow = document.documentElement.style.overflow
    const prevBodyOverflow = document.body.style.overflow
    document.documentElement.style.overflow = 'hidden'
    document.body.style.overflow = 'hidden'
    const onKeyDown = (e: KeyboardEvent) => {
      if (e.key === 'Escape') setAddOpen(false)
    }
    window.addEventListener('keydown', onKeyDown)
    return () => {
      document.documentElement.style.overflow = prevHtmlOverflow
      document.body.style.overflow = prevBodyOverflow
      window.removeEventListener('keydown', onKeyDown)
    }
  }, [addOpen])

  if (!isEditor) return null
  if (pathname.startsWith('/edit') || pathname === '/signin') return null

  // Determine if current page has an editable item
  let editPath: string | null = null
  const wordMatch = matchPath('/explore/word/:wordKey', pathname)
  const catMatch = matchPath('/explore/category/:slug', pathname)
  const groupMatch = matchPath('/explore/group/:slug', pathname)
  const pageMatch = matchPath('/page/:slug', pathname)

  if (wordMatch?.params.wordKey) {
    const key = decodeURIComponent(wordMatch.params.wordKey)
    const w = wordsBySpelling.get(key.toLowerCase()) ?? wordsById.get(key)
    if (w) editPath = `/edit/word/${w.id}`
  } else if (catMatch?.params.slug) {
    const cat = categoriesBySlug.get(catMatch.params.slug)
    if (cat) editPath = `/edit/category/${cat.id}`
  } else if (groupMatch?.params.slug) {
    const group = groupsBySlug.get(groupMatch.params.slug)
    if (group) editPath = `/edit/group/${group.id}`
  } else if (pageMatch?.params.slug) {
    const page = pagesBySlug.get(pageMatch.params.slug)
    if (page) editPath = `/edit/page/${page.id}`
  }

  function goCreate(to: string) {
    setAddOpen(false)
    navigate(to)
  }

  return (
    <>
      {editPath && (
        <button
          type="button"
          onClick={(e) => {
            e.currentTarget.blur()
            navigate(editPath!)
          }}
          className="fab-circle fab-edit inline-flex items-center justify-center"
          aria-label="edit current item"
          title="edit"
        >
          <Pencil className="h-6 w-6" />
        </button>
      )}

      <button
        type="button"
        onClick={(e) => {
          e.currentTarget.blur()
          setAddOpen(true)
        }}
        className="fab-circle fab-add inline-flex items-center justify-center"
        aria-label="create new item"
        title="new"
      >
        <Plus className="h-7 w-7" />
      </button>

      {addOpen && (
        <div
          className="fixed inset-0 z-[1000] bg-bg text-fg flex justify-center overflow-hidden overscroll-none touch-none"
          role="dialog"
          aria-modal="true"
          aria-label="create new item"
        >
          <div className="w-full max-w-[625px] h-[100dvh] flex flex-col justify-between px-4 py-4">
            <div className="flex items-center justify-end">
              <button
                type="button"
                onClick={() => setAddOpen(false)}
                aria-label="close"
                className="inline-flex h-12 w-12 items-center justify-center rounded-[6px] border border-fg cursor-pointer icon-btn"
              >
                <X className="h-5 w-5" />
              </button>
            </div>

            <div className="flex flex-col gap-2.5">
              <button
                type="button"
                onClick={() => goCreate('/edit/word/new')}
                className="flex items-center gap-3 rounded-[6px] border border-fg px-4 py-3.5 text-left text-sm font-semibold cursor-pointer surface-hover"
              >
                <Plus className="h-4 w-4 shrink-0" />
                <span>new word</span>
              </button>
              <button
                type="button"
                onClick={() => goCreate('/edit/group/new')}
                className="flex items-center gap-3 rounded-[6px] border border-fg px-4 py-3.5 text-left text-sm font-semibold cursor-pointer surface-hover"
              >
                <Plus className="h-4 w-4 shrink-0" />
                <span>new group</span>
              </button>
              <button
                type="button"
                onClick={() => goCreate('/edit/category/new')}
                className="flex items-center gap-3 rounded-[6px] border border-fg px-4 py-3.5 text-left text-sm font-semibold cursor-pointer surface-hover"
              >
                <Plus className="h-4 w-4 shrink-0" />
                <span>new category</span>
              </button>
              <button
                type="button"
                onClick={() => goCreate('/edit/example/new')}
                className="flex items-center gap-3 rounded-[6px] border border-fg px-4 py-3.5 text-left text-sm font-semibold cursor-pointer surface-hover"
              >
                <Plus className="h-4 w-4 shrink-0" />
                <span>new example</span>
              </button>
              <button
                type="button"
                onClick={() => goCreate('/edit/page/new')}
                className="flex items-center gap-3 rounded-[6px] border border-fg px-4 py-3.5 text-left text-sm font-semibold cursor-pointer surface-hover"
              >
                <Plus className="h-4 w-4 shrink-0" />
                <span>new page</span>
              </button>
              <button
                type="button"
                onClick={() => goCreate('/edit/phonemes')}
                className="flex items-center gap-3 rounded-[6px] border border-fg px-4 py-3.5 text-left text-sm font-semibold cursor-pointer surface-hover"
              >
                <Pencil className="h-4 w-4 shrink-0" />
                <span>edit phonemes</span>
              </button>
            </div>

            <div className="h-12" />
          </div>
        </div>
      )}
    </>
  )
}
