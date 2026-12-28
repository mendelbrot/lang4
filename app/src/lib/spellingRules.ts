import type { Enums, Tables } from './database.types'

/**
 * Generate all phonotactically valid spellings for a given syllable shape
 * from the phonemes table (excluding reserved 'x' for standard root/grammar generation).
 */
export function getAvailableSpellings(
  shape: Enums<'enum_syllable_shape'>,
  phonemes: Tables<'phonemes'>[],
  usedSpellings: Set<string>,
  currentSpelling?: string | null
): string[] {
  const onsets = phonemes
    .filter((p) => p.position === 'onset' && p.character !== 'x')
    .map((p) => p.character)
  const vowels = phonemes
    .filter((p) => p.position === 'vowel')
    .map((p) => p.character)
  const codas = phonemes
    .filter((p) => p.position === 'coda' && p.character !== 'x')
    .map((p) => p.character)

  const currentLower = currentSpelling?.trim().toLowerCase() ?? ''
  const available: string[] = []

  const check = (candidate: string) => {
    if (candidate === currentLower || !usedSpellings.has(candidate)) {
      available.push(candidate)
    }
  }

  if (shape === 'V') {
    for (const v of vowels) check(v)
  } else if (shape === 'CV') {
    for (const c of onsets) {
      for (const v of vowels) check(c + v)
    }
  } else if (shape === 'VN') {
    for (const v of vowels) {
      for (const n of codas) check(v + n)
    }
  } else if (shape === 'CVN') {
    for (const c of onsets) {
      for (const v of vowels) {
        for (const n of codas) check(c + v + n)
      }
    }
  }

  return available
}

/**
 * Draw up to `count` unique random items using a flat uniform Fisher-Yates partial shuffle.
 */
export function drawRandomSpellings(pool: string[], count = 6): string[] {
  const arr = [...pool]
  const n = Math.min(count, arr.length)
  for (let i = 0; i < n; i++) {
    const j = i + Math.floor(Math.random() * (arr.length - i))
    ;[arr[i], arr[j]] = [arr[j], arr[i]]
  }
  return arr.slice(0, n)
}

/**
 * Draw up to `count` unique spellings statistically favoring the selected sound features
 * (boosting matching phoneme features and down-weighting their opposite_feature_id).
 * Falls back to flat uniform random when no features are selected.
 */
export function drawWeightedSpellings(
  pool: string[],
  selectedFeatureIds: Set<string>,
  phonemesByKey: Map<string, Tables<'phonemes'>>,
  soundFeaturesByPhonemeId: Map<string, Tables<'sound_features'>[]>,
  soundFeaturesById: Map<string, Tables<'sound_features'>>,
  vowels: Set<string>,
  count = 6
): string[] {
  if (selectedFeatureIds.size === 0 || pool.length <= count) {
    return drawRandomSpellings(pool, count)
  }

  const oppositeIds = new Set<string>()
  for (const fid of selectedFeatureIds) {
    const opp = soundFeaturesById.get(fid)?.opposite_feature_id
    if (opp && !selectedFeatureIds.has(opp)) {
      oppositeIds.add(opp)
    }
  }

  function scoreSpelling(sp: string): number {
    let weight = 10
    const posChars: [Enums<'enum_phoneme_position'>, string][] = []
    if (sp.length === 3) {
      posChars.push(['onset', sp[0]], ['vowel', sp[1]], ['coda', sp[2]])
    } else if (sp.length === 2) {
      if (vowels.has(sp[0])) posChars.push(['vowel', sp[0]], ['coda', sp[1]])
      else posChars.push(['onset', sp[0]], ['vowel', sp[1]])
    } else if (sp.length === 1) {
      posChars.push(['vowel', sp[0]])
    }

    for (const [pos, ch] of posChars) {
      const p = phonemesByKey.get(`${pos}:${ch}`)
      if (!p) continue
      const feats = soundFeaturesByPhonemeId.get(p.id) ?? []
      for (const f of feats) {
        if (selectedFeatureIds.has(f.id)) weight *= 2.5
        else if (oppositeIds.has(f.id)) weight *= 0.35
      }
    }
    return Math.max(weight, 0.01)
  }

  const remaining = pool.map((sp) => ({ sp, w: scoreSpelling(sp) }))
  const picked: string[] = []
  const n = Math.min(count, remaining.length)

  for (let k = 0; k < n; k++) {
    let total = 0
    for (const item of remaining) total += item.w
    let r = Math.random() * total
    let chosenIdx = remaining.length - 1
    for (let i = 0; i < remaining.length; i++) {
      r -= remaining[i].w
      if (r <= 0) {
        chosenIdx = i
        break
      }
    }
    picked.push(remaining[chosenIdx].sp)
    remaining.splice(chosenIdx, 1)
  }

  return picked
}

/**
 * Compute expected x-transformed spelling (CV -> CVx, VN -> xVN).
 */
export function computeXTransform(
  spelling: string,
  vowels: Set<string>
): string | null {
  const sp = spelling.trim().toLowerCase()
  if (sp.length !== 2) return null
  const firstIsVowel = vowels.has(sp[0])
  const secondIsVowel = vowels.has(sp[1])
  if (!firstIsVowel && secondIsVowel) return `${sp}x`
  if (firstIsVowel && !secondIsVowel) return `x${sp}`
  return null
}

/**
 * Compute expected complementary spelling using phonemes.complement_phoneme_id.
 * Returns null if spelling contains 'a' (ineligible) or any unknown phoneme.
 */
export function computeComplementSpelling(
  spelling: string,
  phonemes: Tables<'phonemes'>[],
  vowels: Set<string>
): string | null {
  const sp = spelling.trim().toLowerCase()
  if (!sp || sp.includes('a')) return null

  const byId = new Map(phonemes.map((p) => [p.id, p]))
  const byKey = new Map(phonemes.map((p) => [`${p.position}:${p.character}`, p]))

  const posChars: [Enums<'enum_phoneme_position'>, string][] = []
  if (sp.length === 3) {
    posChars.push(['onset', sp[0]], ['vowel', sp[1]], ['coda', sp[2]])
  } else if (sp.length === 2) {
    if (vowels.has(sp[0])) {
      posChars.push(['vowel', sp[0]], ['coda', sp[1]])
    } else {
      posChars.push(['onset', sp[0]], ['vowel', sp[1]])
    }
  } else if (sp.length === 1 && vowels.has(sp[0])) {
    posChars.push(['vowel', sp[0]])
  } else {
    return null
  }

  let out = ''
  for (const [pos, ch] of posChars) {
    const p = byKey.get(`${pos}:${ch}`)
    if (!p) return null
    const comp = byId.get(p.complement_phoneme_id)
    if (!comp) return null
    out += comp.character
  }
  return out
}

export function slugify(text: string): string {
  return text
    .toLowerCase()
    .trim()
    .replace(/[^a-z0-9]+/g, '-')
    .replace(/^-+|-+$/g, '')
}
