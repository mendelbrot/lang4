import { useEffect, useState } from 'react'
import { useNavigate, useParams } from 'react-router'
import { supabase } from '../../lib/supabase'
import { useLexicon } from '../../lib/lexicon'
import { useAuth } from '../auth/AuthContext'
import { slugify } from '../../lib/spellingRules'
import { applyPositionOrder, getInitialPosition } from '../../lib/sortOrder'
import { MarkdownRenderer } from '../../components/MarkdownRenderer'
import type { Enums } from '../../lib/database.types'

const CATEGORY_TYPES: Enums<'enum_category_type'>[] = ['function', 'content']
const SYLLABLE_SHAPES: Enums<'enum_syllable_shape'>[] = ['V', 'CV', 'VN', 'CVN']

export function EditCategoryPage() {
  const { id } = useParams<{ id: string }>()
  const isNew = !id || id === 'new'
  const navigate = useNavigate()
  const { isEditor, loading: authLoading } = useAuth()
  const { snapshot, categoriesById, reload } = useLexicon()

  const existing = !isNew && id ? categoriesById.get(id) : undefined

  const [name, setName] = useState('')
  const [slug, setSlug] = useState('')
  const [slugTouched, setSlugTouched] = useState(false)
  const [type, setType] = useState<Enums<'enum_category_type'>>('content')
  const [shape, setShape] = useState<Enums<'enum_syllable_shape'>>('CVN')
  const [positionBeforeId, setPositionBeforeId] = useState<string>('end')
  const [description, setDescription] = useState('')
  const [expandedMd, setExpandedMd] = useState('')
  const [previewMd, setPreviewMd] = useState(false)
  const [saving, setSaving] = useState(false)
  const [error, setError] = useState<string | null>(null)

  useEffect(() => {
    if (existing) {
      setName(existing.name)
      setSlug(existing.slug)
      setSlugTouched(true)
      setType(existing.type)
      setShape(existing.shape)
      setPositionBeforeId(getInitialPosition(snapshot?.categories ?? [], existing.id))
      setDescription(existing.description)
      setExpandedMd(existing.expanded_md)
    } else if (isNew) {
      setPositionBeforeId('end')
    }
  }, [existing, isNew, snapshot])

  if (!authLoading && !isEditor) {
    return (
      <main className="app-shell">
        <p className="text-error">sign in required to edit.</p>
      </main>
    )
  }

  function handleNameChange(val: string) {
    setName(val)
    if (!slugTouched) {
      setSlug(slugify(val))
    }
  }

  async function handleSave(e: React.FormEvent) {
    e.preventDefault()
    const cleanName = name.trim()
    const cleanSlug = (slug.trim() || slugify(cleanName))
    if (!cleanName || !cleanSlug) {
      setError('name and slug are required.')
      return
    }
    setSaving(true)
    setError(null)

    const allCats = snapshot?.categories ?? []
    const payload = {
      name: cleanName,
      slug: cleanSlug,
      type,
      shape,
      sort_order: existing?.sort_order ?? allCats.length + 1,
      description: description.trim(),
      expanded_md: expandedMd,
    }

    const res = isNew
      ? await supabase.from('categories').insert(payload).select().single()
      : await supabase.from('categories').update(payload).eq('id', id!).select().single()

    if (res.error) {
      setError(res.error.message)
      setSaving(false)
      return
    }

    const orderErr = await applyPositionOrder(
      'categories',
      allCats,
      res.data.id,
      positionBeforeId
    )
    if (orderErr) {
      setError(orderErr)
      setSaving(false)
      return
    }

    await reload()
    navigate(`/explore/category/${res.data.slug}`, { replace: true })
  }

  async function handleDelete() {
    if (isNew || !id) return
    if (!window.confirm(`delete category "${name}"?`)) return
    setSaving(true)
    setError(null)
    const { error: delErr } = await supabase.from('categories').delete().eq('id', id)
    if (delErr) {
      setError(delErr.message)
      setSaving(false)
      return
    }
    await reload()
    navigate('/explore', { replace: true })
  }

  return (
    <main className="app-shell">
      <h1 className="mb-5 text-[2rem] font-medium">
        {isNew ? 'new category' : `edit category: ${existing?.name ?? ''}`}
      </h1>

      <form onSubmit={handleSave} className="space-y-4">
        <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
          <div className="space-y-1">
            <label className="block text-xs font-mono" htmlFor="cat-name">
              name
            </label>
            <input
              id="cat-name"
              type="text"
              required
              value={name}
              onChange={(e) => handleNameChange(e.target.value)}
              className="w-full rounded-[6px] border border-fg bg-bg px-3 py-2 text-sm text-fg focus:outline-none"
            />
          </div>

          <div className="space-y-1">
            <label className="block text-xs font-mono" htmlFor="cat-slug">
              slug
            </label>
            <input
              id="cat-slug"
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

        <div className="grid grid-cols-3 gap-3">
          <div className="space-y-1">
            <label className="block text-xs font-mono" htmlFor="cat-type">
              type
            </label>
            <select
              id="cat-type"
              value={type}
              onChange={(e) => setType(e.target.value as Enums<'enum_category_type'>)}
              className="w-full rounded-[6px] border border-fg bg-bg px-2.5 py-2 font-mono text-sm text-fg focus:outline-none"
            >
              {CATEGORY_TYPES.map((t) => (
                <option key={t} value={t}>
                  {t}
                </option>
              ))}
            </select>
          </div>

          <div className="space-y-1">
            <label className="block text-xs font-mono" htmlFor="cat-shape">
              shape
            </label>
            <select
              id="cat-shape"
              value={shape}
              onChange={(e) => setShape(e.target.value as Enums<'enum_syllable_shape'>)}
              className="w-full rounded-[6px] border border-fg bg-bg px-2.5 py-2 font-mono text-sm text-fg focus:outline-none"
            >
              {SYLLABLE_SHAPES.map((s) => (
                <option key={s} value={s}>
                  {s}
                </option>
              ))}
            </select>
          </div>

          <div className="space-y-1">
            <label className="block text-xs font-mono" htmlFor="cat-pos">
              position
            </label>
            <select
              id="cat-pos"
              value={positionBeforeId}
              onChange={(e) => setPositionBeforeId(e.target.value)}
              className="w-full rounded-[6px] border border-fg bg-bg px-2.5 py-2 text-sm text-fg focus:outline-none"
            >
              <option value="end">end</option>
              {(snapshot?.categories ?? [])
                .filter((c) => c.id !== existing?.id)
                .map((c) => (
                  <option key={c.id} value={c.id}>
                    before: {c.name}
                  </option>
                ))}
            </select>
          </div>
        </div>

        <div className="space-y-1">
          <label className="block text-xs font-mono" htmlFor="cat-desc">
            description
          </label>
          <input
            id="cat-desc"
            type="text"
            value={description}
            onChange={(e) => setDescription(e.target.value)}
            className="w-full rounded-[6px] border border-fg bg-bg px-3 py-2 text-sm text-fg focus:outline-none"
          />
        </div>

        <div className="space-y-1.5">
          <div className="flex items-center justify-between">
            <label className="block text-xs font-mono" htmlFor="cat-md">
              expanded markdown
            </label>
            <button
              type="button"
              onClick={() => setPreviewMd((p) => !p)}
              className="rounded-[6px] border border-fg px-2 py-0.5 text-xs font-mono cursor-pointer surface-hover"
            >
              {previewMd ? 'edit' : 'preview'}
            </button>
          </div>
          {previewMd ? (
            <div className="min-h-36 rounded-[6px] border border-fg p-3">
              <MarkdownRenderer source={expandedMd} />
            </div>
          ) : (
            <textarea
              id="cat-md"
              rows={8}
              value={expandedMd}
              onChange={(e) => setExpandedMd(e.target.value)}
              className="w-full rounded-[6px] border border-fg bg-bg px-3 py-2 font-mono text-sm text-fg focus:outline-none"
            />
          )}
        </div>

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
