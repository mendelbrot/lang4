import { useEffect, useRef, useState } from 'react'
import { useNavigate, useParams } from 'react-router'
import { supabase } from '../../lib/supabase'
import { useLexicon } from '../../lib/lexicon'
import { useAuth } from '../auth/AuthContext'
import { slugify } from '../../lib/spellingRules'
import { applyPositionOrder, getInitialPosition } from '../../lib/sortOrder'
import { MarkdownEditor } from '../../components/MarkdownEditor'

export function EditPagePage() {
  const { id } = useParams<{ id: string }>()
  const isNew = !id || id === 'new'
  const navigate = useNavigate()
  const { isEditor, loading: authLoading } = useAuth()
  const { snapshot, reload } = useLexicon()

  const allPages = snapshot?.pages ?? []
  const existing = !isNew && id ? allPages.find((p) => p.id === id) : undefined

  const [title, setTitle] = useState('')
  const [slug, setSlug] = useState('')
  const [slugTouched, setSlugTouched] = useState(false)
  const [positionBeforeId, setPositionBeforeId] = useState<string>('end')
  const [bodyMd, setBodyMd] = useState('')
  const [saving, setSaving] = useState(false)
  const [error, setError] = useState<string | null>(null)
  const initializedForRef = useRef<string | null>(null)

  useEffect(() => {
    const initKey = isNew ? 'new' : existing?.id ?? null
    if (!initKey || initializedForRef.current === initKey) return

    if (existing) {
      initializedForRef.current = existing.id
      setTitle(existing.title)
      setSlug(existing.slug)
      setSlugTouched(true)
      setPositionBeforeId(getInitialPosition(allPages, existing.id))
      setBodyMd(existing.body_md)
    } else if (isNew) {
      initializedForRef.current = 'new'
      setPositionBeforeId('end')
    }
  }, [existing, isNew, allPages])

  if (!authLoading && !isEditor) {
    return (
      <main className="app-shell">
        <p className="text-error">sign in required to edit.</p>
      </main>
    )
  }

  function handleTitleChange(val: string) {
    setTitle(val)
    if (!slugTouched) {
      setSlug(slugify(val))
    }
  }

  async function handleSave(e: React.FormEvent) {
    e.preventDefault()
    const cleanTitle = title.trim()
    const cleanSlug = slug.trim() || slugify(cleanTitle)
    if (!cleanTitle || !cleanSlug) {
      setError('title and slug are required.')
      return
    }
    setSaving(true)
    setError(null)

    const payload = {
      title: cleanTitle,
      slug: cleanSlug,
      sort_order: existing?.sort_order ?? allPages.length + 1,
      body_md: bodyMd,
    }

    const res = isNew
      ? await supabase.from('pages').insert(payload).select().single()
      : await supabase.from('pages').update(payload).eq('id', id!).select().single()

    if (res.error) {
      setError(res.error.message)
      setSaving(false)
      return
    }

    const orderErr = await applyPositionOrder(
      'pages',
      allPages,
      res.data.id,
      positionBeforeId
    )
    if (orderErr) {
      setError(orderErr)
      setSaving(false)
      return
    }

    await reload()
    navigate(`/page/${res.data.slug}`, { replace: true })
  }

  async function handleDelete() {
    if (isNew || !id) return
    if (!window.confirm(`delete page "${title}"?`)) return
    setSaving(true)
    setError(null)
    const { error: delErr } = await supabase.from('pages').delete().eq('id', id)
    if (delErr) {
      setError(delErr.message)
      setSaving(false)
      return
    }
    await reload()
    navigate('/', { replace: true })
  }

  return (
    <main className="app-shell">
      <h1 className="mb-5 text-[2rem] font-medium">
        {isNew ? 'new page' : `edit page: ${existing?.title ?? ''}`}
      </h1>

      <form onSubmit={handleSave} className="space-y-4">
        <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
          <div className="space-y-1">
            <label className="block text-xs font-mono" htmlFor="pg-title">
              title
            </label>
            <input
              id="pg-title"
              type="text"
              required
              value={title}
              onChange={(e) => handleTitleChange(e.target.value)}
              className="w-full rounded-[6px] border border-fg bg-bg px-3 py-2 text-sm text-fg focus:outline-none"
            />
          </div>

          <div className="space-y-1">
            <label className="block text-xs font-mono" htmlFor="pg-slug">
              slug
            </label>
            <input
              id="pg-slug"
              type="text"
              required
              value={slug}
              onChange={(e) => {
                setSlugTouched(true)
                setSlug(e.target.value)
              }}
              className="w-full rounded-[6px] border border-fg bg-bg px-3 py-2 font-mono text-sm text-fg focus:outline-none"
            />
          </div>
        </div>

        <div className="space-y-1">
          <label className="block text-xs font-mono" htmlFor="pg-pos">
            position
          </label>
          <select
            id="pg-pos"
            value={positionBeforeId}
            onChange={(e) => setPositionBeforeId(e.target.value)}
            className="w-full rounded-[6px] border border-fg bg-bg px-2.5 py-2 text-sm text-fg focus:outline-none"
          >
            <option value="end">end</option>
            {allPages
              .filter((p) => p.id !== existing?.id)
              .map((p) => (
                <option key={p.id} value={p.id}>
                  before: {p.title}
                </option>
              ))}
          </select>
        </div>

        <MarkdownEditor
          id="pg-body"
          label="body markdown"
          value={bodyMd}
          onChange={setBodyMd}
          rows={14}
        />

        {error && <p className="text-sm text-error">{error}</p>}

        <div className="flex items-center justify-between gap-3 pt-2">
          <div className="flex items-center gap-2">
            <button
              type="submit"
              disabled={saving}
              className="rounded-[6px] border border-fg px-4 py-2 text-sm font-semibold cursor-pointer surface-hover disabled:border-fg-muted disabled:text-fg-muted"
            >
              {saving ? 'saving...' : 'save'}
            </button>
            <button
              type="button"
              onClick={() => navigate(-1)}
              className="rounded-[6px] border border-fg px-4 py-2 text-sm cursor-pointer surface-hover"
            >
              cancel
            </button>
          </div>

          {!isNew && (
            <button
              type="button"
              disabled={saving}
              onClick={handleDelete}
              className="rounded-[6px] border border-error px-4 py-2 text-sm text-error cursor-pointer surface-hover"
            >
              delete
            </button>
          )}
        </div>
      </form>
    </main>
  )
}
