import { useEffect, useRef, useState } from 'react'
import { useNavigate, useParams } from 'react-router'
import { Plus, Trash2 } from 'lucide-react'
import { supabase } from '../../lib/supabase'
import { useLexicon } from '../../lib/lexicon'
import { useAuth } from '../auth/AuthContext'
import { applyPositionOrder, getInitialPosition } from '../../lib/sortOrder'
import { parseFormulaTokens, type FormulaToken } from '../../lib/tokens'
import { TokenFormulaEditor } from '../../components/TokenFormulaEditor'
import { WordPickerModal } from '../../components/WordPickerModal'
import { Glyph } from '../../components/Glyph'
import type { Tables } from '../../lib/database.types'

export function EditExamplePage() {
  const { id } = useParams<{ id: string }>()
  const isNew = !id || id === 'new'
  const navigate = useNavigate()
  const { isEditor, loading: authLoading } = useAuth()
  const {
    snapshot,
    examplesById,
    groupsByExampleId,
    wordExamplesByExampleId,
    wordsById,
    reload,
  } = useLexicon()

  const allExamples = snapshot?.examples ?? []
  const allGroups = snapshot?.groups ?? []
  const existing = !isNew && id ? examplesById.get(id) : undefined

  const [tokens, setTokens] = useState<FormulaToken[]>([])
  const [english, setEnglish] = useState('')
  const [tokipona, setTokipona] = useState('')
  const [ithkuil, setIthkuil] = useState('')
  const [positionBeforeId, setPositionBeforeId] = useState<string>('end')
  const [selectedGroupIds, setSelectedGroupIds] = useState<Set<string>>(new Set())
  const [newHighlight, setNewHighlight] = useState('')
  const [wordPickerOpen, setWordPickerOpen] = useState(false)
  const [saving, setSaving] = useState(false)
  const [error, setError] = useState<string | null>(null)
  const initializedForRef = useRef<string | null>(null)

  useEffect(() => {
    const initKey = isNew ? 'new' : existing?.id ?? null
    if (!initKey || initializedForRef.current === initKey) return

    if (existing) {
      initializedForRef.current = existing.id
      setTokens(parseFormulaTokens(existing.formula_tokens))
      setEnglish(existing.english)
      setTokipona(existing.tokipona)
      setIthkuil(existing.ithkuil)
      setPositionBeforeId(getInitialPosition(allExamples, existing.id))
      const gids = (groupsByExampleId.get(existing.id) ?? []).map((g) => g.id)
      setSelectedGroupIds(new Set(gids))
    } else if (isNew) {
      initializedForRef.current = 'new'
      setPositionBeforeId('end')
    }
  }, [existing, isNew, allExamples, groupsByExampleId])

  if (!authLoading && !isEditor) {
    return (
      <main className="app-shell">
        <p className="text-error">sign in required to edit.</p>
      </main>
    )
  }

  const wordLinks = existing ? wordExamplesByExampleId.get(existing.id) ?? [] : []

  function toggleGroup(gid: string) {
    setSelectedGroupIds((prev) => {
      const next = new Set(prev)
      if (next.has(gid)) next.delete(gid)
      else next.add(gid)
      return next
    })
  }

  async function handleSave(e: React.FormEvent) {
    e.preventDefault()
    setSaving(true)
    setError(null)

    const payload = {
      formula_tokens: tokens,
      english: english.trim(),
      tokipona: tokipona.trim(),
      ithkuil: ithkuil.trim(),
      sort_order: existing?.sort_order ?? allExamples.length + 1,
    }

    const res = isNew
      ? await supabase.from('examples').insert(payload).select().single()
      : await supabase.from('examples').update(payload).eq('id', id!).select().single()

    if (res.error) {
      setError(res.error.message)
      setSaving(false)
      return
    }

    const savedId = res.data.id

    const orderErr = await applyPositionOrder(
      'examples',
      allExamples,
      savedId,
      positionBeforeId
    )
    if (orderErr) {
      setError(orderErr)
      setSaving(false)
      return
    }

    // Sync example_groups memberships
    const prevGroupIds = new Set(
      existing ? (groupsByExampleId.get(existing.id) ?? []).map((g) => g.id) : []
    )
    const toAdd = [...selectedGroupIds].filter((gid) => !prevGroupIds.has(gid))
    const toRemove = [...prevGroupIds].filter((gid) => !selectedGroupIds.has(gid))

    if (toAdd.length > 0) {
      const { error: addErr } = await supabase
        .from('example_groups')
        .insert(toAdd.map((gid) => ({ example_id: savedId, group_id: gid })))
      if (addErr) {
        setError(addErr.message)
        setSaving(false)
        return
      }
    }
    if (toRemove.length > 0) {
      const { error: remErr } = await supabase
        .from('example_groups')
        .delete()
        .eq('example_id', savedId)
        .in('group_id', toRemove)
      if (remErr) {
        setError(remErr.message)
        setSaving(false)
        return
      }
    }

    await reload()
    setSaving(false)
    if (isNew) {
      navigate(`/edit/example/${savedId}`, { replace: true })
    } else {
      navigate(-1)
    }
  }

  async function handleDelete() {
    if (isNew || !id) return
    if (!window.confirm('delete this example?')) return
    setSaving(true)
    setError(null)
    const { error: delErr } = await supabase.from('examples').delete().eq('id', id)
    if (delErr) {
      setError(delErr.message)
      setSaving(false)
      return
    }
    await reload()
    navigate('/explore', { replace: true })
  }

  async function handleAddWordLink(word: Tables<'words'>) {
    if (!existing) return
    setWordPickerOpen(false)
    setError(null)
    const { error: insErr } = await supabase.from('word_examples').insert({
      word_id: word.id,
      example_id: existing.id,
      highlight: newHighlight.trim(),
    })
    if (insErr) {
      setError(insErr.message)
      return
    }
    setNewHighlight('')
    await reload()
  }

  async function handleRemoveWordLink(linkId: string) {
    setError(null)
    const { error: delErr } = await supabase
      .from('word_examples')
      .delete()
      .eq('id', linkId)
    if (delErr) {
      setError(delErr.message)
      return
    }
    await reload()
  }

  return (
    <main className="app-shell">
      <h1 className="mb-5 text-[2rem] font-medium">
        {isNew ? 'new example' : 'edit example'}
      </h1>

      <form onSubmit={handleSave} className="space-y-5">
        <TokenFormulaEditor
          label="zirkekpemim formula"
          tokens={tokens}
          onChange={setTokens}
          allowSpecials
          allowLiteral
        />

        <div className="space-y-1">
          <label className="block text-xs font-mono" htmlFor="ex-en">
            english
          </label>
          <textarea
            id="ex-en"
            rows={2}
            value={english}
            onChange={(e) => setEnglish(e.target.value)}
            className="w-full rounded-[6px] border border-fg bg-bg px-3 py-2 text-sm text-fg focus:outline-none"
          />
        </div>

        <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
          <div className="space-y-1">
            <label className="block text-xs font-mono" htmlFor="ex-tp">
              toki pona
            </label>
            <input
              id="ex-tp"
              type="text"
              value={tokipona}
              onChange={(e) => setTokipona(e.target.value)}
              className="w-full rounded-[6px] border border-fg bg-bg px-3 py-2 text-sm text-fg focus:outline-none"
            />
          </div>

          <div className="space-y-1">
            <label className="block text-xs font-mono" htmlFor="ex-ith">
              ithkuil
            </label>
            <input
              id="ex-ith"
              type="text"
              value={ithkuil}
              onChange={(e) => setIthkuil(e.target.value)}
              className="w-full rounded-[6px] border border-fg bg-bg px-3 py-2 text-sm text-fg focus:outline-none"
            />
          </div>
        </div>

        <div className="space-y-1">
          <label className="block text-xs font-mono" htmlFor="ex-pos">
            position
          </label>
          <select
            id="ex-pos"
            value={positionBeforeId}
            onChange={(e) => setPositionBeforeId(e.target.value)}
            className="w-full rounded-[6px] border border-fg bg-bg px-2.5 py-2 text-sm text-fg focus:outline-none"
          >
            <option value="end">end</option>
            {allExamples
              .filter((ex) => ex.id !== existing?.id)
              .map((ex) => (
                <option key={ex.id} value={ex.id}>
                  before: {ex.english.slice(0, 60) || '(untitled)'}
                </option>
              ))}
          </select>
        </div>

        {/* Groups */}
        {allGroups.length > 0 && (
          <section className="space-y-2">
            <div className="text-xs font-mono">groups</div>
            <div className="flex flex-wrap gap-2">
              {allGroups.map((g) => {
                const active = selectedGroupIds.has(g.id)
                return (
                  <button
                    key={g.id}
                    type="button"
                    onClick={() => toggleGroup(g.id)}
                    className={`rounded-[6px] border px-2.5 py-1 text-sm cursor-pointer surface-hover ${
                      active
                        ? 'border-fg surface-active font-semibold'
                        : 'border-fg-muted text-fg-muted'
                    }`}
                  >
                    {g.name}
                  </button>
                )
              })}
            </div>
          </section>
        )}

        {/* Word-Example connections (once example exists) */}
        {!isNew && existing && (
          <section className="space-y-3 rounded-[6px] border border-fg p-3">
            <div className="text-xs font-mono">linked words & highlights</div>

            {wordLinks.length > 0 && (
              <ul className="m-0 p-0 list-none border-t border-fg">
                {wordLinks.map((we) => {
                  const w = wordsById.get(we.word_id)
                  return (
                    <li
                      key={we.id}
                      className="flex items-center justify-between gap-2 border-b border-fg py-2"
                    >
                      <div className="flex items-center gap-2 min-w-0">
                        {w?.spelling && (
                          <Glyph spelling={w.spelling} className="w-6 h-6" />
                        )}
                        <span className="font-mono text-sm font-bold">
                          {w?.spelling ?? w?.definition[0] ?? ''}
                        </span>
                        {we.highlight && (
                          <span className="font-mono text-xs text-fg-muted truncate">
                            {we.highlight}
                          </span>
                        )}
                      </div>
                      <button
                        type="button"
                        onClick={() => handleRemoveWordLink(we.id)}
                        aria-label="remove word link"
                        className="inline-flex h-8 w-8 shrink-0 items-center justify-center cursor-pointer icon-btn"
                      >
                        <Trash2 className="h-4 w-4 text-error" />
                      </button>
                    </li>
                  )
                })}
              </ul>
            )}

            <div className="flex flex-wrap items-center gap-2 pt-1">
              <input
                type="text"
                value={newHighlight}
                onChange={(e) => setNewHighlight(e.target.value)}
                placeholder="highlight tag (optional)..."
                className="flex-1 min-w-40 rounded-[6px] border border-fg bg-bg px-2.5 py-1.5 font-mono text-xs text-fg placeholder:text-fg-muted focus:outline-none"
              />
              <button
                type="button"
                onClick={() => setWordPickerOpen(true)}
                className="inline-flex items-center gap-1 rounded-[6px] border border-fg px-2.5 py-1.5 text-xs font-mono cursor-pointer surface-hover"
              >
                <Plus className="h-3.5 w-3.5" />
                <span>link word</span>
              </button>
            </div>
          </section>
        )}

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

      {wordPickerOpen && (
        <WordPickerModal
          title="link word to example"
          onSelect={handleAddWordLink}
          onClose={() => setWordPickerOpen(false)}
        />
      )}
    </main>
  )
}
