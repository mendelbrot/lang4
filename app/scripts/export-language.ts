import { existsSync, mkdirSync, readdirSync, unlinkSync, writeFileSync } from 'node:fs'
import { dirname, resolve } from 'node:path'
import { fileURLToPath } from 'node:url'
import { config } from 'dotenv'
import { createClient } from '@supabase/supabase-js'
import type { Database } from '../src/lib/database.types'
import type { LexiconSnapshot } from '../src/lib/lexicon'
import { buildExportFiles } from '../src/lib/exportLanguage'

const __dirname = dirname(fileURLToPath(import.meta.url))
const appRoot = resolve(__dirname, '..')
const dataRoot = resolve(appRoot, 'data')

config({ path: resolve(appRoot, '.env.local') })

const supabaseUrl = process.env.VITE_SUPABASE_URL
const supabaseKey = process.env.VITE_SUPABASE_PUBLISHABLE_KEY

if (!supabaseUrl || !supabaseKey) {
  console.error('Missing VITE_SUPABASE_URL or VITE_SUPABASE_PUBLISHABLE_KEY in app/.env.local')
  process.exit(1)
}

const supabase = createClient<Database>(supabaseUrl, supabaseKey)

function cleanStaleFiles(dir: string, ext: string, keepAbsPaths: Set<string>): number {
  if (!existsSync(dir)) return 0
  let removed = 0
  for (const entry of readdirSync(dir, { withFileTypes: true })) {
    const full = resolve(dir, entry.name)
    if (entry.isDirectory()) {
      removed += cleanStaleFiles(full, ext, keepAbsPaths)
    } else if (entry.name.endsWith(ext) && !keepAbsPaths.has(full)) {
      unlinkSync(full)
      removed++
    }
  }
  return removed
}

async function main() {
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
    console.error('Supabase query failed:', firstError.message)
    process.exit(1)
  }

  const snapshot: LexiconSnapshot = {
    phonemes: phonemes.data ?? [],
    sound_features: sound_features.data ?? [],
    word_sound_features: word_sound_features.data ?? [],
    phoneme_sound_features: phoneme_sound_features.data ?? [],
    categories: categories.data ?? [],
    groups: groups.data ?? [],
    word_groups: word_groups.data ?? [],
    words: words.data ?? [],
    relation_types: relation_types.data ?? [],
    word_relations: word_relations.data ?? [],
    examples: examples.data ?? [],
    word_examples: word_examples.data ?? [],
    example_groups: example_groups.data ?? [],
    pages: pages.data ?? [],
  }

  const files = buildExportFiles(snapshot)
  const writtenPaths = new Set<string>()

  for (const f of files) {
    const absPath = resolve(dataRoot, f.path)
    mkdirSync(dirname(absPath), { recursive: true })
    writeFileSync(absPath, f.content, 'utf-8')
    writtenPaths.add(absPath)
  }

  // Remove stale markdown files or extra words/*.psv files that no longer exist in DB
  const removedMd = cleanStaleFiles(resolve(dataRoot, 'markdown'), '.md', writtenPaths)
  const removedWords = cleanStaleFiles(resolve(dataRoot, 'words'), '.psv', writtenPaths)

  console.log(
    `Exported ${files.length} files to ${dataRoot}` +
      (removedMd + removedWords > 0
        ? ` (removed ${removedMd + removedWords} stale files)`
        : '')
  )
}

main()
