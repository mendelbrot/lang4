import { useEffect, useState } from 'react'
import { Link, Route, Routes } from 'react-router'
import { supabase } from './lib/supabase'
import { useAuth } from './features/auth/AuthContext'

interface ConnectionStatus {
  categoriesCount: number
  wordsCount: number
  phonemesCount: number
  error: string | null
}

function HomePage() {
  const { isEditor } = useAuth()
  const [status, setStatus] = useState<ConnectionStatus | null>(null)

  useEffect(() => {
    let active = true
    async function loadCounts() {
      const [cats, words, phonemes] = await Promise.all([
        supabase.from('categories').select('id', { count: 'exact', head: true }),
        supabase.from('words').select('id', { count: 'exact', head: true }),
        supabase.from('phonemes').select('id', { count: 'exact', head: true }),
      ])
      if (!active) return
      const err = cats.error || words.error || phonemes.error
      setStatus({
        categoriesCount: cats.count ?? 0,
        wordsCount: words.count ?? 0,
        phonemesCount: phonemes.count ?? 0,
        error: err ? err.message : null,
      })
    }
    loadCounts()
    return () => {
      active = false
    }
  }, [])

  return (
    <div className="space-y-6">
      <div className="space-y-2">
        <h1 className="text-3xl font-semibold tracking-tight">zirkekpemim</h1>
        <p className="text-neutral-400">
          {isEditor ? 'Edit mode enabled.' : 'Explore mode (read-only).'}
        </p>
      </div>

      <section className="rounded-lg border border-neutral-800 bg-neutral-900/60 p-4">
        <h2 className="text-sm font-medium uppercase tracking-wider text-neutral-400">
          Supabase Connection
        </h2>
        {!status ? (
          <p className="mt-2 text-sm text-neutral-400">Checking database...</p>
        ) : status.error ? (
          <p className="mt-2 text-sm text-red-400">Error: {status.error}</p>
        ) : (
          <dl className="mt-3 grid grid-cols-3 gap-4 text-sm">
            <div>
              <dt className="text-neutral-400">Categories</dt>
              <dd className="text-xl font-semibold">{status.categoriesCount}</dd>
            </div>
            <div>
              <dt className="text-neutral-400">Words</dt>
              <dd className="text-xl font-semibold">{status.wordsCount}</dd>
            </div>
            <div>
              <dt className="text-neutral-400">Phonemes</dt>
              <dd className="text-xl font-semibold">{status.phonemesCount}</dd>
            </div>
          </dl>
        )}
      </section>
    </div>
  )
}

function SignInPage() {
  const { user, signIn, signOut } = useAuth()
  const [email, setEmail] = useState('')
  const [password, setPassword] = useState('')
  const [error, setError] = useState<string | null>(null)
  const [submitting, setSubmitting] = useState(false)

  async function handleSubmit(e: React.FormEvent) {
    e.preventDefault()
    setSubmitting(true)
    setError(null)
    const err = await signIn(email, password)
    setError(err)
    setSubmitting(false)
  }

  if (user) {
    return (
      <div className="max-w-sm space-y-4">
        <h1 className="text-xl font-semibold">Signed in</h1>
        <p className="text-sm text-neutral-400">{user.email}</p>
        <button
          type="button"
          onClick={() => signOut()}
          className="rounded-md bg-neutral-800 px-4 py-2 text-sm font-medium hover:bg-neutral-700"
        >
          Sign out
        </button>
      </div>
    )
  }

  return (
    <form onSubmit={handleSubmit} className="max-w-sm space-y-4">
      <h1 className="text-xl font-semibold">Editor Sign In</h1>
      <div className="space-y-1">
        <label className="block text-sm text-neutral-300" htmlFor="email">
          Email
        </label>
        <input
          id="email"
          type="email"
          required
          value={email}
          onChange={(e) => setEmail(e.target.value)}
          className="w-full rounded-md border border-neutral-700 bg-neutral-900 px-3 py-2 text-sm"
        />
      </div>
      <div className="space-y-1">
        <label className="block text-sm text-neutral-300" htmlFor="password">
          Password
        </label>
        <input
          id="password"
          type="password"
          required
          value={password}
          onChange={(e) => setPassword(e.target.value)}
          className="w-full rounded-md border border-neutral-700 bg-neutral-900 px-3 py-2 text-sm"
        />
      </div>
      {error && <p className="text-sm text-red-400">{error}</p>}
      <button
        type="submit"
        disabled={submitting}
        className="rounded-md bg-white px-4 py-2 text-sm font-medium text-neutral-950 hover:bg-neutral-200 disabled:opacity-50"
      >
        {submitting ? 'Signing in...' : 'Sign in'}
      </button>
    </form>
  )
}

export default function App() {
  const { isEditor, user } = useAuth()

  return (
    <div className="min-h-screen bg-neutral-950 text-neutral-100">
      <header className="border-b border-neutral-800">
        <div className="mx-auto flex max-w-5xl items-center justify-between px-4 py-3">
          <Link to="/" className="font-semibold tracking-tight">
            zirkekpemim
          </Link>
          <nav className="flex items-center gap-4 text-sm">
            <span className="rounded-full border border-neutral-800 px-2.5 py-0.5 text-xs text-neutral-400">
              {isEditor ? 'Edit Mode' : 'Explore Mode'}
            </span>
            <Link to="/signin" className="text-neutral-300 hover:text-white">
              {user ? 'Account' : 'Sign in'}
            </Link>
          </nav>
        </div>
      </header>
      <main className="mx-auto max-w-5xl px-4 py-8">
        <Routes>
          <Route path="/" element={<HomePage />} />
          <Route path="/signin" element={<SignInPage />} />
        </Routes>
      </main>
    </div>
  )
}
