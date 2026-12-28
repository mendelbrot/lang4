import { useState } from 'react'
import { supabase } from '../../lib/supabase'
import { useLexicon } from '../../lib/lexicon'
import { useAuth } from '../auth/AuthContext'
import type { Enums, Tables } from '../../lib/database.types'

const POSITIONS: Enums<'enum_phoneme_position'>[] = ['onset', 'vowel', 'coda']
const COORD_MAP: Record<string, number> = { '0': 10, '1': 50, '2': 90 }

function PhonemePreview({ segments }: { segments: string[] }) {
  const lines: [number, number, number, number][] = []
  for (const seg of segments) {
    const [a, b] = seg.split('.')
    if (!a || !b || a.length !== 2 || b.length !== 2) continue
    const y1 = COORD_MAP[a[0]]
    const x1 = COORD_MAP[a[1]]
    const y2 = COORD_MAP[b[0]]
    const x2 = COORD_MAP[b[1]]
    if (y1 !== undefined && x1 !== undefined && y2 !== undefined && x2 !== undefined) {
      lines.push([x1, y1, x2, y2])
    }
  }
  return (
    <svg viewBox="0 0 100 100" className="w-9 h-9 shrink-0 block">
      <rect width="100" height="100" fill="var(--bg)" />
      <g stroke="var(--fg)" strokeWidth="6" strokeLinecap="round">
        {lines.map(([x1, y1, x2, y2], idx) => (
          <line key={idx} x1={x1} y1={y1} x2={x2} y2={y2} />
        ))}
      </g>
    </svg>
  )
}

export function EditPhonemesPage() {
  const { isEditor, loading: authLoading } = useAuth()
  const { snapshot, reload } = useLexicon()
  const [activePos, setActivePos] = useState<Enums<'enum_phoneme_position'>>('onset')
  const [editingId, setEditingId] = useState<string | null>(null)
  const [strokesInput, setStrokesInput] = useState('')
  const [complementId, setComplementId] = useState('')
  const [saving, setSaving] = useState(false)
  const [error, setError] = useState<string | null>(null)

  if (!authLoading && !isEditor) {
    return (
      <main className="app-shell">
        <p className="text-error">sign in required to edit.</p>
      </main>
    )
  }

  const phonemes = (snapshot?.phonemes ?? []).filter((p) => p.position === activePos)
  const byId = new Map(phonemes.map((p) => [p.id, p]))

  function startEdit(p: Tables<'phonemes'>) {
    setEditingId(p.id)
    setStrokesInput(p.stroke_segments.join('-'))
    setComplementId(p.complement_phoneme_id)
    setError(null)
  }

  async function savePhoneme(p: Tables<'phonemes'>) {
    const segments = strokesInput
      .split(/[-\s,]+/)
      .map((s) => s.trim())
      .filter(Boolean)
    setSaving(true)
    setError(null)

    const { error: updErr } = await supabase
      .from('phonemes')
      .update({
        stroke_segments: segments,
        complement_phoneme_id: complementId || p.complement_phoneme_id,
      })
      .eq('id', p.id)

    if (updErr) {
      setError(updErr.message)
      setSaving(false)
      return
    }

    setEditingId(null)
    setSaving(false)
    await reload()
  }

  return (
    <main className="app-shell space-y-5">
      <h1 className="text-[2rem] font-medium">phonemes</h1>

      <div className="flex gap-2">
        {POSITIONS.map((pos) => (
          <button
            key={pos}
            type="button"
            onClick={() => {
              setActivePos(pos)
              setEditingId(null)
            }}
            className={`rounded-[6px] border px-3 py-1.5 text-sm font-mono cursor-pointer surface-hover ${
              activePos === pos
                ? 'border-fg surface-active font-semibold'
                : 'border-fg-muted text-fg-muted'
            }`}
          >
            {pos}
          </button>
        ))}
      </div>

      {error && <p className="text-sm text-error">{error}</p>}

      <ul className="m-0 p-0 list-none border-t border-fg">
        {phonemes.map((p) => {
          const comp = byId.get(p.complement_phoneme_id)
          const isEditing = editingId === p.id
          const liveSegments = isEditing
            ? strokesInput
                .split(/[-\s,]+/)
                .map((s) => s.trim())
                .filter(Boolean)
            : p.stroke_segments

          return (
            <li key={p.id} className="border-b border-fg py-2.5 space-y-2">
              <div className="flex items-center justify-between gap-3">
                <div className="flex items-center gap-3 min-w-0">
                  <div className="rounded-[4px] border border-fg overflow-hidden">
                    <PhonemePreview segments={liveSegments} />
                  </div>
                  <span className="font-mono text-lg font-bold w-6">{p.character}</span>
                  <span className="font-mono text-xs text-fg-muted truncate">
                    {p.stroke_segments.join('-')}
                  </span>
                </div>

                <div className="flex items-center gap-3 shrink-0">
                  <span className="font-mono text-xs">
                    comp: {comp?.character ?? p.character}
                  </span>
                  {!isEditing && (
                    <button
                      type="button"
                      onClick={() => startEdit(p)}
                      className="rounded-[6px] border border-fg px-2.5 py-1 text-xs font-mono cursor-pointer surface-hover"
                    >
                      edit
                    </button>
                  )}
                </div>
              </div>

              {isEditing && (
                <div className="flex flex-wrap items-center gap-2 pl-12">
                  <input
                    type="text"
                    value={strokesInput}
                    onChange={(e) => setStrokesInput(e.target.value)}
                    placeholder="e.g. 00.10-02.11"
                    aria-label="stroke segments"
                    className="flex-1 min-w-40 rounded-[6px] border border-fg bg-bg px-2.5 py-1.5 font-mono text-xs text-fg focus:outline-none"
                  />
                  <select
                    value={complementId}
                    onChange={(e) => setComplementId(e.target.value)}
                    aria-label="complement phoneme"
                    className="rounded-[6px] border border-fg bg-bg px-2.5 py-1.5 font-mono text-xs text-fg focus:outline-none"
                  >
                    {phonemes.map((cand) => (
                      <option key={cand.id} value={cand.id}>
                        comp: {cand.character}
                        {cand.id === p.id ? ' (self)' : ''}
                      </option>
                    ))}
                  </select>
                  <button
                    type="button"
                    disabled={saving}
                    onClick={() => savePhoneme(p)}
                    className="rounded-[6px] border border-fg px-3 py-1.5 text-xs font-mono font-semibold cursor-pointer surface-hover"
                  >
                    save
                  </button>
                  <button
                    type="button"
                    onClick={() => setEditingId(null)}
                    className="rounded-[6px] border border-fg px-3 py-1.5 text-xs font-mono cursor-pointer surface-hover"
                  >
                    cancel
                  </button>
                </div>
              )}
            </li>
          )
        })}
      </ul>
    </main>
  )
}
