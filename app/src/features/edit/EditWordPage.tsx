import { useEffect, useMemo, useRef, useState } from 'react'
import { useNavigate, useParams } from 'react-router'
import { Plus, RefreshCw, Trash2 } from 'lucide-react'
import { supabase } from '../../lib/supabase'
import { useLexicon } from '../../lib/lexicon'
import { useAuth } from '../auth/AuthContext'
import {
  computeComplementSpelling,
  computeXTransform,
  drawWeightedSpellings,
  getAvailableSpellings,
} from '../../lib/spellingRules'
import { applyPositionOrder, getInitialPosition } from '../../lib/sortOrder'
import { parseFormulaTokens, type FormulaToken } from '../../lib/tokens'
import { wordUrl } from '../../lib/wordUrl'
import { Glyph } from '../../components/Glyph'
import { MarkdownEditor } from '../../components/MarkdownEditor'
import { TokenFormulaEditor } from '../../components/TokenFormulaEditor'
import { WordPickerModal } from '../../components/WordPickerModal'
import type { Tables } from '../../lib/database.types'

export function EditWordPage() {
  const { id } = useParams<{ id: string }>()
  const isNew = !id || id === 'new'
  const navigate = useNavigate()
  const { isEditor, loading: authLoading } = useAuth()
  const {
    snapshot,
    wordsById,
    wordsBySpelling,
    wordsByCategoryId,
    categoriesById,
    groupsByWordId,
    relationsByWordId,
    phonemesByKey,
    soundFeaturesById,
    soundFeaturesByWordId,
    soundFeaturesByPhonemeId,
    vowels,
    reload,
  } = useLexicon()

  const categories = snapshot?.categories ?? []
  const allGroups = snapshot?.groups ?? []
  const allSoundFeatures = snapshot?.sound_features ?? []
  const relationTypes = snapshot?.relation_types ?? []
  const phonemes = snapshot?.phonemes ?? []
  const existing = !isNew && id ? wordsById.get(id) : undefined

  const [categoryId, setCategoryId] = useState('')
  const [spelling, setSpelling] = useState('')
  const [definitionsText, setDefinitionsText] = useState('')
  const [origins, setOrigins] = useState('')
  const [derivationTokens, setDerivationTokens] = useState<FormulaToken[]>([])
  const [positionBeforeId, setPositionBeforeId] = useState<string>('end')
  const [expandedMd, setExpandedMd] = useState('')
  const [selectedGroupIds, setSelectedGroupIds] = useState<Set<string>>(new Set())
  const [selectedFeatureIds, setSelectedFeatureIds] = useState<Set<string>>(new Set())
  const [candidates, setCandidates] = useState<string[]>([])
  const [relPickerOpen, setRelPickerOpen] = useState(false)
  const [newRelTypeId, setNewRelTypeId] = useState('')
  const [newRelDir, setNewRelDir] = useState<'forward' | 'reverse'>('forward')
  const [saving, setSaving] = useState(false)
  const [error, setError] = useState<string | null>(null)
  const initializedForRef = useRef<string | null>(null)

  useEffect(() => {
    const initKey = isNew ? 'new' : existing?.id ?? null
    if (!initKey || initializedForRef.current === initKey) return

    if (existing) {
      initializedForRef.current = existing.id
      setCategoryId(existing.category_id)
      setSpelling(existing.spelling ?? '')
      setDefinitionsText(existing.definition.join('\n'))
      setOrigins(existing.origins)
      setDerivationTokens(parseFormulaTokens(existing.derivation))
      const siblings = wordsByCategoryId.get(existing.category_id) ?? []
      setPositionBeforeId(getInitialPosition(siblings, existing.id))
      setExpandedMd(existing.expanded_md)
      const gids = (groupsByWordId.get(existing.id) ?? []).map((g) => g.id)
      setSelectedGroupIds(new Set(gids))
      const sfids = (soundFeaturesByWordId.get(existing.id) ?? []).map((sf) => sf.id)
      setSelectedFeatureIds(new Set(sfids))
    } else if (isNew && categories.length > 0) {
      initializedForRef.current = 'new'
      const defaultCat = categories.find((c) => c.type === 'content') ?? categories[0]
      setCategoryId(defaultCat.id)
      setPositionBeforeId('end')
    }
  }, [existing, isNew, categories, groupsByWordId, soundFeaturesByWordId, wordsByCategoryId])

  useEffect(() => {
    if (!newRelTypeId && relationTypes.length > 0) {
      setNewRelTypeId(relationTypes[0].id)
    }
  }, [newRelTypeId, relationTypes])

  const selectedCategory = categoryId ? categoriesById.get(categoryId) : undefined

  const usedSpellings = useMemo(() => {
    const s = new Set<string>()
    for (const key of wordsBySpelling.keys()) s.add(key)
    return s
  }, [wordsBySpelling])

  const availablePool = useMemo(() => {
    if (!selectedCategory) return []
    return getAvailableSpellings(
      selectedCategory.shape,
      phonemes,
      usedSpellings,
      existing?.spelling
    )
  }, [selectedCategory, phonemes, usedSpellings, existing?.spelling])

  // Draw weighted candidates whenever category/shape or selected sound features change
  useEffect(() => {
    setCandidates(
      drawWeightedSpellings(
        availablePool,
        selectedFeatureIds,
        phonemesByKey,
        soundFeaturesByPhonemeId,
        soundFeaturesById,
        vowels,
        6
      )
    )
  }, [
    availablePool,
    selectedFeatureIds,
    phonemesByKey,
    soundFeaturesByPhonemeId,
    soundFeaturesById,
    vowels,
  ])

  const duplicateWarning = useMemo(() => {
    const clean = spelling.trim().toLowerCase()
    if (!clean) return null
    const owner = wordsBySpelling.get(clean)
    if (owner && owner.id !== existing?.id) {
      return `spelling "${clean}" is already used by "${owner.definition[0] ?? owner.id}"`
    }
    return null
  }, [spelling, wordsBySpelling, existing?.id])

  const relations = existing ? relationsByWordId.get(existing.id) ?? [] : []

  if (!authLoading && !isEditor) {
    return (
      <main className="app-shell">
        <p className="text-error">sign in required to edit.</p>
      </main>
    )
  }

  function toggleGroup(gid: string) {
    setSelectedGroupIds((prev) => {
      const next = new Set(prev)
      if (next.has(gid)) next.delete(gid)
      else next.add(gid)
      return next
    })
  }

  function toggleSoundFeature(sfid: string) {
    setSelectedFeatureIds((prev) => {
      const next = new Set(prev)
      if (next.has(sfid)) next.delete(sfid)
      else next.add(sfid)
      return next
    })
  }

  async function handleSave(e: React.FormEvent) {
    e.preventDefault()
    if (!categoryId) {
      setError('category is required.')
      return
    }
    setSaving(true)
    setError(null)

    const defs = definitionsText
      .split('\n')
      .map((s) => s.trim())
      .filter(Boolean)

    const cleanSpelling = spelling.trim().toLowerCase() || null

    const categorySiblings = wordsByCategoryId.get(categoryId) ?? []
    const payload = {
      category_id: categoryId,
      spelling: cleanSpelling,
      definition: defs,
      origins: origins.trim(),
      derivation: derivationTokens.length > 0 ? derivationTokens : null,
      sort_order: existing?.sort_order ?? categorySiblings.length + 1,
      expanded_md: expandedMd,
    }

    const res = isNew
      ? await supabase.from('words').insert(payload).select().single()
      : await supabase.from('words').update(payload).eq('id', id!).select().single()

    if (res.error) {
      setError(res.error.message)
      setSaving(false)
      return
    }

    const savedId = res.data.id

    const orderErr = await applyPositionOrder(
      'words',
      categorySiblings,
      savedId,
      positionBeforeId
    )
    if (orderErr) {
      setError(orderErr)
      setSaving(false)
      return
    }

    // Sync word_groups memberships
    const prevGroupIds = new Set(
      existing ? (groupsByWordId.get(existing.id) ?? []).map((g) => g.id) : []
    )
    const toAdd = [...selectedGroupIds].filter((gid) => !prevGroupIds.has(gid))
    const toRemove = [...prevGroupIds].filter((gid) => !selectedGroupIds.has(gid))

    if (toAdd.length > 0) {
      const { error: addErr } = await supabase
        .from('word_groups')
        .insert(toAdd.map((gid) => ({ word_id: savedId, group_id: gid })))
      if (addErr) {
        setError(addErr.message)
        setSaving(false)
        return
      }
    }
    if (toRemove.length > 0) {
      const { error: remErr } = await supabase
        .from('word_groups')
        .delete()
        .eq('word_id', savedId)
        .in('group_id', toRemove)
      if (remErr) {
        setError(remErr.message)
        setSaving(false)
        return
      }
    }

    // Sync word_sound_features
    const prevFeatureIds = new Set(
      existing ? (soundFeaturesByWordId.get(existing.id) ?? []).map((sf) => sf.id) : []
    )
    const sfToAdd = [...selectedFeatureIds].filter((fid) => !prevFeatureIds.has(fid))
    const sfToRemove = [...prevFeatureIds].filter((fid) => !selectedFeatureIds.has(fid))

    if (sfToAdd.length > 0) {
      const { error: sfAddErr } = await supabase
        .from('word_sound_features')
        .insert(sfToAdd.map((fid) => ({ word_id: savedId, sound_feature_id: fid })))
      if (sfAddErr) {
        setError(sfAddErr.message)
        setSaving(false)
        return
      }
    }
    if (sfToRemove.length > 0) {
      const { error: sfRemErr } = await supabase
        .from('word_sound_features')
        .delete()
        .eq('word_id', savedId)
        .in('sound_feature_id', sfToRemove)
      if (sfRemErr) {
        setError(sfRemErr.message)
        setSaving(false)
        return
      }
    }

    await reload()
    navigate(wordUrl(res.data), { replace: true })
  }

  async function handleDelete() {
    if (isNew || !id) return
    if (!window.confirm(`delete word "${spelling || existing?.definition[0] || ''}"?`)) return
    setSaving(true)
    setError(null)
    const parentCat = existing ? categoriesById.get(existing.category_id) : undefined
    const { error: delErr } = await supabase.from('words').delete().eq('id', id)
    if (delErr) {
      setError(delErr.message)
      setSaving(false)
      return
    }
    await reload()
    navigate(parentCat ? `/explore/category/${parentCat.slug}` : '/explore', {
      replace: true,
    })
  }

  async function handleAddRelation(target: Tables<'words'>) {
    if (!existing || !newRelTypeId) return
    setRelPickerOpen(false)
    setError(null)
    const rt = relationTypes.find((r) => r.id === newRelTypeId)
    const isForward = rt?.is_symmetric ? true : newRelDir === 'forward'
    const source_word_id = isForward ? existing.id : target.id
    const target_word_id = isForward ? target.id : existing.id

    const { error: relErr } = await supabase.from('word_relations').insert({
      source_word_id,
      target_word_id,
      relation_type_id: newRelTypeId,
    })
    if (relErr) {
      setError(relErr.message)
      return
    }
    await reload()
  }

  async function handleRemoveRelation(relId: string) {
    setError(null)
    const { error: relErr } = await supabase
      .from('word_relations')
      .delete()
      .eq('id', relId)
    if (relErr) {
      setError(relErr.message)
      return
    }
    await reload()
  }

  async function handleSyncPartnerSpelling(partnerId: string, expectedSpelling: string) {
    setError(null)
    const { error: updErr } = await supabase
      .from('words')
      .update({ spelling: expectedSpelling })
      .eq('id', partnerId)
    if (updErr) {
      setError(updErr.message)
      return
    }
    await reload()
  }

  const activeRelType = relationTypes.find((r) => r.id === newRelTypeId)

  return (
    <main className="app-shell">
      <h1 className="mb-5 text-[2rem] font-medium">
        {isNew ? 'new word' : `edit word: ${existing?.spelling ?? existing?.definition[0] ?? ''}`}
      </h1>

      <form onSubmit={handleSave} className="space-y-6">
        {/* Category & position */}
        <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
          <div className="space-y-1">
            <label className="block text-xs font-mono" htmlFor="w-cat">
              category
            </label>
            <select
              id="w-cat"
              required
              value={categoryId}
              onChange={(e) => {
                const nextCatId = e.target.value
                setCategoryId(nextCatId)
                const nextSibs = wordsByCategoryId.get(nextCatId) ?? []
                setPositionBeforeId(
                  existing && existing.category_id === nextCatId
                    ? getInitialPosition(nextSibs, existing.id)
                    : 'end'
                )
              }}
              className="w-full rounded-[6px] border border-fg bg-bg px-2.5 py-2 text-sm text-fg focus:outline-none"
            >
              {categories.map((c) => (
                <option key={c.id} value={c.id}>
                  {c.name} ({c.shape})
                </option>
              ))}
            </select>
          </div>

          <div className="space-y-1">
            <label className="block text-xs font-mono" htmlFor="w-pos">
              position
            </label>
            <select
              id="w-pos"
              value={positionBeforeId}
              onChange={(e) => setPositionBeforeId(e.target.value)}
              className="w-full rounded-[6px] border border-fg bg-bg px-2.5 py-2 text-sm text-fg focus:outline-none"
            >
              <option value="end">end</option>
              {(wordsByCategoryId.get(categoryId) ?? [])
                .filter((w) => w.id !== existing?.id)
                .map((w) => (
                  <option key={w.id} value={w.id}>
                    before: {[w.spelling, w.definition[0]].filter(Boolean).join(' — ')}
                  </option>
                ))}
            </select>
          </div>
        </div>

        {/* Spelling + live glyph + flat random picker */}
        <section className="space-y-2.5 rounded-[6px] border border-fg p-3">
          <div className="flex items-center gap-3">
            <div className="flex h-14 w-14 shrink-0 items-center justify-center rounded-[6px] border border-fg">
              {spelling.trim() ? (
                <Glyph spelling={spelling.trim()} className="w-11 h-11" />
              ) : (
                <span className="block w-11 h-11" />
              )}
            </div>
            <div className="flex-1 space-y-1">
              <label className="block text-xs font-mono" htmlFor="w-spelling">
                spelling ({selectedCategory?.shape ?? ''})
              </label>
              <input
                id="w-spelling"
                type="text"
                value={spelling}
                onChange={(e) => setSpelling(e.target.value)}
                className="w-full rounded-[6px] border border-fg bg-bg px-3 py-2 font-mono text-base font-bold text-fg focus:outline-none"
              />
            </div>
          </div>

          {duplicateWarning && (
            <p className="text-xs text-warning">{duplicateWarning}</p>
          )}

          {/* Sound feature toggles for weighted sound symbolism */}
          {allSoundFeatures.length > 0 && (
            <div className="flex flex-wrap gap-1.5 pt-1">
              {allSoundFeatures.map((sf) => {
                const active = selectedFeatureIds.has(sf.id)
                return (
                  <button
                    key={sf.id}
                    type="button"
                    title={sf.description}
                    onClick={() => toggleSoundFeature(sf.id)}
                    className={`rounded-[6px] border px-2 py-0.5 text-xs font-mono cursor-pointer surface-hover ${
                      active
                        ? 'border-fg surface-active font-semibold'
                        : 'border-fg-muted text-fg-muted'
                    }`}
                  >
                    {sf.name}
                  </button>
                )
              })}
            </div>
          )}

          {/* Weighted random candidate picker */}
          <div className="pt-1 space-y-2">
            <div className="flex items-center justify-between">
              <span className="text-xs font-mono text-fg-muted">
                available suggestions ({availablePool.length})
              </span>
              <button
                type="button"
                onClick={() =>
                  setCandidates(
                    drawWeightedSpellings(
                      availablePool,
                      selectedFeatureIds,
                      phonemesByKey,
                      soundFeaturesByPhonemeId,
                      soundFeaturesById,
                      vowels,
                      6
                    )
                  )
                }
                disabled={availablePool.length === 0}
                className="inline-flex items-center gap-1.5 rounded-[6px] border border-fg px-2.5 py-1 text-xs font-mono cursor-pointer surface-hover disabled:border-fg-muted disabled:text-fg-muted"
              >
                <RefreshCw className="h-3.5 w-3.5" />
                <span>redraw</span>
              </button>
            </div>

            {candidates.length > 0 && (
              <div className="grid grid-cols-3 sm:grid-cols-6 gap-2">
                {candidates.map((cand) => (
                  <button
                    key={cand}
                    type="button"
                    onClick={() => setSpelling(cand)}
                    className={`flex flex-col items-center rounded-[6px] border border-fg p-1.5 cursor-pointer surface-hover ${
                      spelling.trim().toLowerCase() === cand ? 'surface-active' : ''
                    }`}
                  >
                    <Glyph spelling={cand} className="w-10 h-10" />
                    <span className="mt-1 font-mono text-xs font-bold">{cand}</span>
                  </button>
                ))}
              </div>
            )}
          </div>
        </section>

        {/* Definitions (one per line) */}
        <div className="space-y-1">
          <label className="block text-xs font-mono" htmlFor="w-defs">
            definitions (one per line; first is primary gloss)
          </label>
          <textarea
            id="w-defs"
            rows={4}
            value={definitionsText}
            onChange={(e) => setDefinitionsText(e.target.value)}
            className="w-full rounded-[6px] border border-fg bg-bg px-3 py-2 text-sm text-fg focus:outline-none"
          />
        </div>

        {/* Origins */}
        <div className="space-y-1">
          <label className="block text-xs font-mono" htmlFor="w-origins">
            origins
          </label>
          <input
            id="w-origins"
            type="text"
            value={origins}
            onChange={(e) => setOrigins(e.target.value)}
            className="w-full rounded-[6px] border border-fg bg-bg px-3 py-2 font-mono text-sm text-fg focus:outline-none"
          />
        </div>

        {/* Derivation (optional compositional formula; empty = semantic prime) */}
        <TokenFormulaEditor
          label="derivation (optional; leave empty for semantic prime)"
          tokens={derivationTokens}
          onChange={setDerivationTokens}
          allowSpecials={false}
          allowLiteral={false}
          emptyHint="semantic prime (no derivation)"
        />

        {/* Groups (multi-membership toggles) */}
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

        {/* Expanded markdown */}
        <MarkdownEditor
          id="w-md"
          label="expanded markdown"
          value={expandedMd}
          onChange={setExpandedMd}
          rows={7}
        />

        {/* Relations (available once word exists) */}
        {!isNew && existing && (
          <section className="space-y-3 rounded-[6px] border border-fg p-3">
            <div className="text-xs font-mono">relations</div>

            {relations.length > 0 && (
              <ul className="m-0 p-0 list-none border-t border-fg">
                {relations.map((rel) => {
                  const currentSp = spelling.trim().toLowerCase()
                  const partnerSp = rel.otherWord.spelling?.trim().toLowerCase() ?? ''
                  let expectedPartner: string | null = null
                  if (currentSp) {
                    if (
                      rel.relationType.spelling_rule === 'x_transform' &&
                      rel.direction === 'forward'
                    ) {
                      expectedPartner = computeXTransform(currentSp, vowels)
                    } else if (rel.relationType.spelling_rule === 'complement') {
                      expectedPartner = computeComplementSpelling(currentSp, phonemes, vowels)
                    }
                  }
                  const outOfSync =
                    expectedPartner !== null && expectedPartner !== partnerSp

                  return (
                    <li
                      key={`${rel.relation.id}-${rel.direction}`}
                      className="border-b border-fg py-2 space-y-1.5"
                    >
                      <div className="flex items-center justify-between gap-2">
                        <div className="flex items-center gap-2 min-w-0">
                          <span className="text-xs font-mono text-fg-muted">
                            {rel.label}
                          </span>
                          {rel.otherWord.spelling && (
                            <Glyph spelling={rel.otherWord.spelling} className="w-6 h-6" />
                          )}
                          <span className="font-mono text-sm font-bold">
                            {rel.otherWord.spelling ?? ''}
                          </span>
                          <span className="text-xs truncate">
                            {rel.otherWord.definition[0] ?? ''}
                          </span>
                        </div>
                        <button
                          type="button"
                          onClick={() => handleRemoveRelation(rel.relation.id)}
                          aria-label="remove relation"
                          className="inline-flex h-8 w-8 shrink-0 items-center justify-center cursor-pointer icon-btn"
                        >
                          <Trash2 className="h-4 w-4 text-error" />
                        </button>
                      </div>

                      {outOfSync && expectedPartner && (
                        <div className="flex items-center justify-between gap-2 text-xs text-warning">
                          <span>
                            spelling mismatch: expected partner "{expectedPartner}"
                          </span>
                          <button
                            type="button"
                            onClick={() =>
                              handleSyncPartnerSpelling(rel.otherWord.id, expectedPartner!)
                            }
                            className="rounded-[4px] border border-warning px-2 py-0.5 font-mono cursor-pointer surface-hover"
                          >
                            sync
                          </button>
                        </div>
                      )}
                    </li>
                  )
                })}
              </ul>
            )}

            {/* Add relation controls */}
            {relationTypes.length > 0 && (
              <div className="flex flex-wrap items-center gap-2 pt-1">
                <select
                  value={newRelTypeId}
                  onChange={(e) => setNewRelTypeId(e.target.value)}
                  className="rounded-[6px] border border-fg bg-bg px-2.5 py-1.5 text-xs font-mono text-fg focus:outline-none"
                >
                  {relationTypes.map((rt) => (
                    <option key={rt.id} value={rt.id}>
                      {rt.name}
                    </option>
                  ))}
                </select>

                {activeRelType && !activeRelType.is_symmetric && (
                  <select
                    value={newRelDir}
                    onChange={(e) => setNewRelDir(e.target.value as 'forward' | 'reverse')}
                    className="rounded-[6px] border border-fg bg-bg px-2.5 py-1.5 text-xs font-mono text-fg focus:outline-none"
                  >
                    <option value="forward">{activeRelType.forward_label}</option>
                    <option value="reverse">{activeRelType.reverse_label}</option>
                  </select>
                )}

                <button
                  type="button"
                  onClick={() => setRelPickerOpen(true)}
                  className="inline-flex items-center gap-1 rounded-[6px] border border-fg px-2.5 py-1.5 text-xs font-mono cursor-pointer surface-hover"
                >
                  <Plus className="h-3.5 w-3.5" />
                  <span>pick word</span>
                </button>
              </div>
            )}
          </section>
        )}

        {error && <p className="text-sm text-error">{error}</p>}

        {/* Save / Cancel / Delete */}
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

      {relPickerOpen && (
        <WordPickerModal
          title="select related word"
          excludeWordId={existing?.id}
          onSelect={handleAddRelation}
          onClose={() => setRelPickerOpen(false)}
        />
      )}
    </main>
  )
}
