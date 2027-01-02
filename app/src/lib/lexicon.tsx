import {
  createContext,
  useCallback,
  useContext,
  useEffect,
  useMemo,
  useState,
  type ReactNode,
} from 'react'
import { supabase } from './supabase'
import { useAuth } from '../features/auth/AuthContext'
import { getLocalLexiconSnapshot } from './loadLocalData'
import type { Tables } from './database.types'

export interface LexiconSnapshot {
  phonemes: Tables<'phonemes'>[]
  sound_features: Tables<'sound_features'>[]
  word_sound_features: Tables<'word_sound_features'>[]
  phoneme_sound_features: Tables<'phoneme_sound_features'>[]
  categories: Tables<'categories'>[]
  groups: Tables<'groups'>[]
  word_groups: Tables<'word_groups'>[]
  words: Tables<'words'>[]
  relation_types: Tables<'relation_types'>[]
  word_relations: Tables<'word_relations'>[]
  examples: Tables<'examples'>[]
  word_examples: Tables<'word_examples'>[]
  example_groups: Tables<'example_groups'>[]
  pages: Tables<'pages'>[]
}

export interface WordRelationView {
  relation: Tables<'word_relations'>
  relationType: Tables<'relation_types'>
  otherWord: Tables<'words'>
  direction: 'forward' | 'reverse'
  label: string
}

export interface LexiconContextValue {
  snapshot: LexiconSnapshot | null
  loading: boolean
  error: string | null
  reload: () => Promise<void>
  wordsById: Map<string, Tables<'words'>>
  wordsBySpelling: Map<string, Tables<'words'>>
  categoriesById: Map<string, Tables<'categories'>>
  categoriesBySlug: Map<string, Tables<'categories'>>
  groupsById: Map<string, Tables<'groups'>>
  groupsBySlug: Map<string, Tables<'groups'>>
  groupsByCategoryId: Map<string, Tables<'groups'>[]>
  wordsByCategoryId: Map<string, Tables<'words'>[]>
  wordsByGroupId: Map<string, Tables<'words'>[]>
  groupsByWordId: Map<string, Tables<'groups'>[]>
  relationTypesById: Map<string, Tables<'relation_types'>>
  relationsByWordId: Map<string, WordRelationView[]>
  examplesById: Map<string, Tables<'examples'>>
  examplesByWordId: Map<string, { example: Tables<'examples'>; highlights: string[] }[]>
  examplesByGroupId: Map<string, { example: Tables<'examples'>; highlights: string[] }[]>
  groupsByExampleId: Map<string, Tables<'groups'>[]>
  wordExamplesByExampleId: Map<string, Tables<'word_examples'>[]>
  phonemesByKey: Map<string, Tables<'phonemes'>>
  soundFeaturesById: Map<string, Tables<'sound_features'>>
  soundFeaturesByWordId: Map<string, Tables<'sound_features'>[]>
  soundFeaturesByPhonemeId: Map<string, Tables<'sound_features'>[]>
  vowels: Set<string>
  pagesBySlug: Map<string, Tables<'pages'>>
}

const LexiconContext = createContext<LexiconContextValue | null>(null)

export async function fetchLexiconSnapshot(): Promise<LexiconSnapshot> {
  const [
    phonemes,
    sound_features,
    word_sound_features,
    phoneme_sound_features,
    categories,
    groups,
    word_groups,
    words,
    relation_types,
    word_relations,
    examples,
    word_examples,
    example_groups,
    pages,
  ] = await Promise.all([
    supabase.from('phonemes').select('*').order('position').order('character'),
    supabase.from('sound_features').select('*').order('name'),
    supabase.from('word_sound_features').select('*'),
    supabase.from('phoneme_sound_features').select('*'),
    supabase.from('categories').select('*').order('sort_order').order('name'),
    supabase.from('groups').select('*').order('sort_order').order('name'),
    supabase.from('word_groups').select('*'),
    supabase.from('words').select('*').order('sort_order').order('spelling'),
    supabase.from('relation_types').select('*').order('name'),
    supabase.from('word_relations').select('*'),
    supabase.from('examples').select('*').order('sort_order').order('created_at'),
    supabase.from('word_examples').select('*'),
    supabase.from('example_groups').select('*'),
    supabase.from('pages').select('*').order('sort_order').order('title'),
  ])

  const firstError =
    phonemes.error ||
    sound_features.error ||
    word_sound_features.error ||
    phoneme_sound_features.error ||
    categories.error ||
    groups.error ||
    word_groups.error ||
    words.error ||
    relation_types.error ||
    word_relations.error ||
    examples.error ||
    word_examples.error ||
    example_groups.error ||
    pages.error

  if (firstError) {
    throw new Error(firstError.message)
  }

  const typeRank: Record<string, number> = { function: 0, content: 1 }
  const sortedCategories = [...(categories.data ?? [])].sort(
    (a, b) =>
      (typeRank[a.type] ?? 99) - (typeRank[b.type] ?? 99) ||
      a.sort_order - b.sort_order ||
      a.name.localeCompare(b.name)
  )
  const catRank = new Map(sortedCategories.map((c, idx) => [c.id, idx]))

  const sortedGroups = [...(groups.data ?? [])].sort(
    (a, b) =>
      (catRank.get(a.category_id) ?? 999) - (catRank.get(b.category_id) ?? 999) ||
      a.sort_order - b.sort_order ||
      a.name.localeCompare(b.name)
  )

  const sortedWords = [...(words.data ?? [])].sort(
    (a, b) =>
      (catRank.get(a.category_id) ?? 999) - (catRank.get(b.category_id) ?? 999) ||
      a.sort_order - b.sort_order ||
      (a.spelling ?? '').localeCompare(b.spelling ?? '')
  )

  return {
    phonemes: phonemes.data ?? [],
    sound_features: sound_features.data ?? [],
    word_sound_features: word_sound_features.data ?? [],
    phoneme_sound_features: phoneme_sound_features.data ?? [],
    categories: sortedCategories,
    groups: sortedGroups,
    word_groups: word_groups.data ?? [],
    words: sortedWords,
    relation_types: relation_types.data ?? [],
    word_relations: word_relations.data ?? [],
    examples: examples.data ?? [],
    word_examples: word_examples.data ?? [],
    example_groups: example_groups.data ?? [],
    pages: pages.data ?? [],
  }
}

export function LexiconProvider({ children }: { children: ReactNode }) {
  const { isEditor } = useAuth()
  const [snapshot, setSnapshot] = useState<LexiconSnapshot | null>(() =>
    getLocalLexiconSnapshot()
  )
  const [loading, setLoading] = useState(false)
  const [error, setError] = useState<string | null>(null)

  const reload = useCallback(async () => {
    if (!isEditor) {
      setSnapshot(getLocalLexiconSnapshot())
      setLoading(false)
      setError(null)
      return
    }
    setLoading(true)
    setError(null)
    try {
      const data = await fetchLexiconSnapshot()
      setSnapshot(data)
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Failed to load lexicon')
    } finally {
      setLoading(false)
    }
  }, [isEditor])

  useEffect(() => {
    reload()
  }, [reload])

  const value = useMemo<LexiconContextValue>(() => {
    const wordsById = new Map<string, Tables<'words'>>()
    const wordsBySpelling = new Map<string, Tables<'words'>>()
    const categoriesById = new Map<string, Tables<'categories'>>()
    const categoriesBySlug = new Map<string, Tables<'categories'>>()
    const groupsById = new Map<string, Tables<'groups'>>()
    const groupsBySlug = new Map<string, Tables<'groups'>>()
    const groupsByCategoryId = new Map<string, Tables<'groups'>[]>()
    const wordsByCategoryId = new Map<string, Tables<'words'>[]>()
    const wordsByGroupId = new Map<string, Tables<'words'>[]>()
    const groupsByWordId = new Map<string, Tables<'groups'>[]>()
    const relationTypesById = new Map<string, Tables<'relation_types'>>()
    const relationsByWordId = new Map<string, WordRelationView[]>()
    const examplesById = new Map<string, Tables<'examples'>>()
    const examplesByWordId = new Map<
      string,
      { example: Tables<'examples'>; highlights: string[] }[]
    >()
    const examplesByGroupId = new Map<
      string,
      { example: Tables<'examples'>; highlights: string[] }[]
    >()
    const groupsByExampleId = new Map<string, Tables<'groups'>[]>()
    const wordExamplesByExampleId = new Map<string, Tables<'word_examples'>[]>()
    const phonemesByKey = new Map<string, Tables<'phonemes'>>()
    const soundFeaturesById = new Map<string, Tables<'sound_features'>>()
    const soundFeaturesByWordId = new Map<string, Tables<'sound_features'>[]>()
    const soundFeaturesByPhonemeId = new Map<string, Tables<'sound_features'>[]>()
    const vowels = new Set<string>()
    const pagesBySlug = new Map<string, Tables<'pages'>>()

    if (snapshot) {
      for (const sf of snapshot.sound_features) {
        soundFeaturesById.set(sf.id, sf)
      }
      for (const p of snapshot.phonemes) {
        phonemesByKey.set(`${p.position}:${p.character}`, p)
        soundFeaturesByPhonemeId.set(p.id, [])
        if (p.position === 'vowel') vowels.add(p.character)
      }
      for (const psf of snapshot.phoneme_sound_features) {
        const sf = soundFeaturesById.get(psf.sound_feature_id)
        if (sf) soundFeaturesByPhonemeId.get(psf.phoneme_id)?.push(sf)
      }
      for (const c of snapshot.categories) {
        categoriesById.set(c.id, c)
        categoriesBySlug.set(c.slug, c)
        groupsByCategoryId.set(c.id, [])
        wordsByCategoryId.set(c.id, [])
      }
      for (const g of snapshot.groups) {
        groupsById.set(g.id, g)
        groupsBySlug.set(g.slug, g)
        wordsByGroupId.set(g.id, [])
        examplesByGroupId.set(g.id, [])
        const catGroups = groupsByCategoryId.get(g.category_id)
        if (catGroups) catGroups.push(g)
      }
      for (const w of snapshot.words) {
        wordsById.set(w.id, w)
        if (w.spelling) wordsBySpelling.set(w.spelling.toLowerCase(), w)
        const catWords = wordsByCategoryId.get(w.category_id)
        if (catWords) catWords.push(w)
        groupsByWordId.set(w.id, [])
        relationsByWordId.set(w.id, [])
        examplesByWordId.set(w.id, [])
        soundFeaturesByWordId.set(w.id, [])
      }
      for (const wsf of snapshot.word_sound_features) {
        const sf = soundFeaturesById.get(wsf.sound_feature_id)
        if (sf) soundFeaturesByWordId.get(wsf.word_id)?.push(sf)
      }
      for (const wg of snapshot.word_groups) {
        const w = wordsById.get(wg.word_id)
        const g = groupsById.get(wg.group_id)
        if (w && g) {
          wordsByGroupId.get(g.id)?.push(w)
          groupsByWordId.get(w.id)?.push(g)
        }
      }
      for (const rt of snapshot.relation_types) {
        relationTypesById.set(rt.id, rt)
      }
      for (const rel of snapshot.word_relations) {
        const rt = relationTypesById.get(rel.relation_type_id)
        const src = wordsById.get(rel.source_word_id)
        const tgt = wordsById.get(rel.target_word_id)
        if (!rt || !src || !tgt) continue

        relationsByWordId.get(src.id)?.push({
          relation: rel,
          relationType: rt,
          otherWord: tgt,
          direction: 'forward',
          label: rt.forward_label,
        })
        relationsByWordId.get(tgt.id)?.push({
          relation: rel,
          relationType: rt,
          otherWord: src,
          direction: 'reverse',
          label: rt.is_symmetric ? rt.forward_label : rt.reverse_label,
        })
      }
      for (const ex of snapshot.examples) {
        examplesById.set(ex.id, ex)
        groupsByExampleId.set(ex.id, [])
        wordExamplesByExampleId.set(ex.id, [])
      }
      const highlightsByExampleId = new Map<string, string[]>()
      const exampleIdsByWord = new Map<string, Set<string>>()
      for (const we of snapshot.word_examples) {
        wordExamplesByExampleId.get(we.example_id)?.push(we)
        if (we.highlight) {
          const hls = highlightsByExampleId.get(we.example_id) ?? []
          if (!hls.includes(we.highlight)) {
            hls.push(we.highlight)
          }
          highlightsByExampleId.set(we.example_id, hls)
        }
        let exSet = exampleIdsByWord.get(we.word_id)
        if (!exSet) {
          exSet = new Set()
          exampleIdsByWord.set(we.word_id, exSet)
        }
        exSet.add(we.example_id)
      }
      for (const [wid, exSet] of exampleIdsByWord) {
        const list = examplesByWordId.get(wid) ?? []
        for (const eid of exSet) {
          const ex = examplesById.get(eid)
          if (ex) {
            list.push({
              example: ex,
              highlights: highlightsByExampleId.get(eid) ?? [],
            })
          }
        }
        list.sort((a, b) => a.example.sort_order - b.example.sort_order)
        examplesByWordId.set(wid, list)
      }
      for (const eg of snapshot.example_groups) {
        const ex = examplesById.get(eg.example_id)
        const grp = groupsById.get(eg.group_id)
        if (ex && grp) {
          groupsByExampleId.get(ex.id)?.push(grp)
          examplesByGroupId.get(grp.id)?.push({
            example: ex,
            highlights: highlightsByExampleId.get(ex.id) ?? [],
          })
        }
      }
      for (const list of examplesByGroupId.values()) {
        list.sort((a, b) => a.example.sort_order - b.example.sort_order)
      }
      for (const pg of snapshot.pages) {
        pagesBySlug.set(pg.slug, pg)
      }
    }

    return {
      snapshot,
      loading,
      error,
      reload,
      wordsById,
      wordsBySpelling,
      categoriesById,
      categoriesBySlug,
      groupsById,
      groupsBySlug,
      groupsByCategoryId,
      wordsByCategoryId,
      wordsByGroupId,
      groupsByWordId,
      relationTypesById,
      relationsByWordId,
      examplesById,
      examplesByWordId,
      examplesByGroupId,
      groupsByExampleId,
      wordExamplesByExampleId,
      phonemesByKey,
      soundFeaturesById,
      soundFeaturesByWordId,
      soundFeaturesByPhonemeId,
      vowels,
      pagesBySlug,
    }
  }, [snapshot, loading, error, reload])

  return (
    <LexiconContext.Provider value={value}>{children}</LexiconContext.Provider>
  )
}

export function useLexicon(): LexiconContextValue {
  const ctx = useContext(LexiconContext)
  if (!ctx) throw new Error('useLexicon must be used within LexiconProvider')
  return ctx
}
