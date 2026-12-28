import { useEffect, useState } from 'react'
import { useNavigate, useParams } from 'react-router'
import { supabase } from '../../lib/supabase'
import { useLexicon } from '../../lib/lexicon'
import { useAuth } from '../auth/AuthContext'
import { slugify } from '../../lib/spellingRules'
import { applyPositionOrder, getInitialPosition } from '../../lib/sortOrder'
import { MarkdownRenderer } from '../../components/MarkdownRenderer'

export function EditGroupPage() {
  const { id } = useParams<{ id: string }>()
  const isNew = !id || id === 'new'
  const navigate = useNavigate()
  const { isEditor, loading: authLoading } = useAuth()
  const { snapshot, groupsById, reload } = useLexicon()

  const categories = snapshot?.categories ?? []
  const existing = !isNew && id ? groupsById.get(id) : undefined

  const [name, setName] = useState('')
  const [slug, setSlug] = useState('')
  const [slugTouched, setSlugTouched] = useState(false)
  const [categoryId, setCategoryId] = useState('')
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
      setCategoryId(existing.category_id)
      const allGroups = snapshot?.groups ?? []
      setPositionBeforeId(getInitialPosition(allGroups, existing.id))
      setDescription(existing.description)
      setExpandedMd(existing.expanded_md)
    } else if (isNew && snapshot) {
      if (!categoryId && categories.length > 0) {
        setCategoryId(categories[0].id)
      }
      setPositionBeforeId('end')
    }
  }, [existing, isNew, snapshot, categories, categoryId])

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
    const cleanSlug = slug.trim() || slugify(cleanName)
    if (!cleanName || !cleanSlug || !categoryId) {
      setError('name, slug, and category are required.')
      return
    }
    setSaving(true)
    setError(null)

    const allGroups = snapshot?.groups ?? []
    const payload = {
      name: cleanName,
      slug: cleanSlug,
      category_id: categoryId,
      sort_order: existing?.sort_order ?? allGroups.length + 1,
      description: description.trim(),
      expanded_md: expandedMd,
    }

    const res = isNew
      ? await supabase.from('groups').insert(payload).select().single()
      : await supabase.from('groups').update(payload).eq('id', id!).select().single()

    if (res.error) {
      setError(res.error.message)
      setSaving(false)
      return
    }

    const orderErr = await applyPositionOrder(
      'groups',
      allGroups,
      res.data.id,
      positionBeforeId
    )
    if (orderErr) {
      setError(orderErr)
      setSaving(false)
      return
    }

    await reload()
    navigate(`/explore/group/${res.data.slug}`, { replace: true })
  }

  async function handleDelete() {
    if (isNew || !id) return
    if (!window.confirm(`delete group "${name}"?`)) return
    setSaving(true)
    setError(null)
    const { error: delErr } = await supabase.from('groups').delete().eq('id', id)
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
        {isNew ? 'new group' : `edit group: ${existing?.name ?? ''}`}
      </h1>

      <form onSubmit={handleSave} className="space-y-4">
        <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
          <div className="space-y-1">
            <label className="block text-xs font-mono" htmlFor="grp-name">
              name
            </label>
            <input
              id="grp-name"
              type="text"
              required
              value={name}
              onChange={(e) => handleNameChange(e.target.value)}
              className="w-full rounded-[6px] border border-fg bg-bg px-3 py-2 text-sm text-fg focus:outline-none"
            />
          </div>

          <div className="space-y-1">
            <label className="block text-xs font-mono" htmlFor="grp-slug">
              slug
            </label>
            <input
              id="grp-slug"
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

        <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
          <div className="space-y-1">
            <label className="block text-xs font-mono" htmlFor="grp-cat">
              category
            </label>
            <select
              id="grp-cat"
              required
              value={categoryId}
              onChange={(e) => setCategoryId(e.target.value)}
              className="w-full rounded-[6px] border border-fg bg-bg px-2.5 py-2 text-sm text-fg focus:outline-none"
            >
              {categories.map((c) => (
                <option key={c.id} value={c.id}>
                  {c.name}
                </option>
              ))}
            </select>
          </div>

          <div className="space-y-1">
            <label className="block text-xs font-mono" htmlFor="grp-pos">
              position
            </label>
            <select
              id="grp-pos"
              value={positionBeforeId}
              onChange={(e) => setPositionBeforeId(e.target.value)}
              className="w-full rounded-[6px] border border-fg bg-bg px-2.5 py-2 text-sm text-fg focus:outline-none"
            >
              <option value="end">end</option>
              {(snapshot?.groups ?? [])
                .filter((g) => g.id !== existing?.id)
                .map((g) => (
                  <option key={g.id} value={g.id}>
                    before: {g.name}
                  </option>
                ))}
            </select>
          </div>
        </div>

        <div className="space-y-1">
          <label className="block text-xs font-mono" htmlFor="grp-desc">
            description
          </label>
          <input
            id="grp-desc"
            type="text"
            value={description}
            onChange={(e) => setDescription(e.target.value)}
            className="w-full rounded-[6px] border border-fg bg-bg px-3 py-2 text-sm text-fg focus:outline-none"
          />
        </div>

        <div className="space-y-1.5">
          <div className="flex items-center justify-between">
            <label className="block text-xs font-mono" htmlFor="grp-md">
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
              id="grp-md"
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
