import { useState } from 'react'
import { useAuth } from './AuthContext'

export function SignInPage() {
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

  return (
    <main className="app-shell">
      {user ? (
        <div className="space-y-4">
          <h1 className="text-[2rem] font-medium">signed in</h1>
          <p className="text-sm text-success">{user.email}</p>
          <button
            type="button"
            onClick={() => signOut()}
            className="rounded-[6px] border border-fg px-4 py-2 text-sm font-semibold cursor-pointer surface-hover"
          >
            sign out
          </button>
        </div>
      ) : (
        <form onSubmit={handleSubmit} className="space-y-4">
          <h1 className="text-[2rem] font-medium">sign in</h1>
          <div className="space-y-1">
            <label className="block text-sm" htmlFor="email">
              email
            </label>
            <input
              id="email"
              type="email"
              required
              value={email}
              onChange={(e) => setEmail(e.target.value)}
              className="w-full rounded-[6px] border border-fg bg-bg px-3 py-2 text-sm text-fg focus:outline-none"
            />
          </div>
          <div className="space-y-1">
            <label className="block text-sm" htmlFor="password">
              password
            </label>
            <input
              id="password"
              type="password"
              required
              value={password}
              onChange={(e) => setPassword(e.target.value)}
              className="w-full rounded-[6px] border border-fg bg-bg px-3 py-2 text-sm text-fg focus:outline-none"
            />
          </div>
          {error && <p className="text-sm text-error">{error}</p>}
          <button
            type="submit"
            disabled={submitting}
            className="rounded-[6px] border border-fg px-4 py-2 text-sm font-semibold cursor-pointer surface-hover disabled:text-fg-muted disabled:border-fg-muted"
          >
            {submitting ? 'signing in...' : 'sign in'}
          </button>
        </form>
      )}
    </main>
  )
}
