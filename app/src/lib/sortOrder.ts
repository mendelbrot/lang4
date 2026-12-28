import { supabase } from './supabase'

export interface OrderedItem {
  id: string
  sort_order: number
}

/**
 * Determine the initial "position" select value for an existing item
 * among its sorted siblings: either the next sibling's ID ("before <next>")
 * or "end" if it is currently last (or new).
 */
export function getInitialPosition(
  siblings: OrderedItem[],
  currentId?: string
): string {
  if (!currentId) return 'end'
  const idx = siblings.findIndex((item) => item.id === currentId)
  if (idx === -1 || idx === siblings.length - 1) return 'end'
  return siblings[idx + 1].id
}

/**
 * Place `savedId` at `beforeId` ('end' or a sibling's id) within `siblings`,
 * and persist sequential 1..N sort_order updates only for rows that changed.
 */
export async function applyPositionOrder(
  table: 'words' | 'groups' | 'categories' | 'examples' | 'pages',
  siblings: OrderedItem[],
  savedId: string,
  beforeId: string
): Promise<string | null> {
  const withoutCurrent = siblings.filter((item) => item.id !== savedId)
  const insertIdx =
    beforeId === 'end'
      ? withoutCurrent.length
      : withoutCurrent.findIndex((item) => item.id === beforeId)

  const targetIdx = insertIdx === -1 ? withoutCurrent.length : insertIdx
  const orderedIds = [
    ...withoutCurrent.slice(0, targetIdx).map((i) => i.id),
    savedId,
    ...withoutCurrent.slice(targetIdx).map((i) => i.id),
  ]

  const prevOrderById = new Map(siblings.map((i) => [i.id, i.sort_order]))
  const updates: PromiseLike<{ error: { message: string } | null }>[] = []

  orderedIds.forEach((rowId, idx) => {
    const nextOrder = idx + 1
    if (rowId === savedId || prevOrderById.get(rowId) !== nextOrder) {
      updates.push(
        supabase.from(table).update({ sort_order: nextOrder }).eq('id', rowId)
      )
    }
  })

  const results = await Promise.all(updates)
  const failed = results.find((r) => r.error)
  return failed?.error?.message ?? null
}
