import { Link } from 'react-router'
import { useLexicon } from '../../lib/lexicon'
import { ScriptLine } from '../../components/ScriptLine'

export function LandingPage() {
  const { snapshot, loading, error } = useLexicon()

  const pages = snapshot?.pages ?? []
  const wordCount = snapshot?.words.length ?? 0
  const categoryCount = snapshot?.categories.length ?? 0

  return (
    <main className="app-shell">
      <div className="min-h-[72px] flex items-center">
        <ScriptLine text="zir kek pe mim" glyphClassName="w-[68px] h-[68px]" />
      </div>
      <h1 className="mt-2 mb-4 pb-1.5 text-[2rem] font-medium border-b border-fg">
        ZirKekPeMim
      </h1>

      {error && (
        <div className="mb-4 rounded-[6px] border border-error p-3 text-sm text-error">
          {error}
        </div>
      )}

      <ul className="m-0 p-0 list-none border-t border-fg">
        <li className="border-b border-fg">
          <details>
            <summary className="toc-summary flex items-baseline justify-between gap-3 px-2 py-2.5 cursor-pointer invert-hover">
              <span className="toc-name font-semibold">pages</span>
              <span className="text-sm opacity-75">{pages.length}</span>
            </summary>
            <ul className="m-0 px-2 py-2.5 list-none border-t border-fg grid grid-cols-1 sm:grid-cols-2 gap-2">
              {pages.map((p) => (
                <li key={p.id}>
                  <Link
                    to={`/page/${p.slug}`}
                    className="block rounded-[6px] px-2.5 py-2 font-semibold no-underline invert-hover"
                  >
                    {p.title}
                  </Link>
                </li>
              ))}
              {!loading && pages.length === 0 && (
                <li className="px-2.5 py-1 text-sm opacity-75">no pages yet</li>
              )}
            </ul>
          </details>
        </li>

        <li className="border-b border-fg">
          <Link
            to="/search"
            className="flex items-baseline justify-between gap-3 px-2 py-2.5 no-underline invert-hover"
          >
            <span className="font-semibold">search</span>
            <span className="text-sm opacity-75">{wordCount}</span>
          </Link>
        </li>

        <li className="border-b border-fg">
          <Link
            to="/explore"
            className="flex items-baseline justify-between gap-3 px-2 py-2.5 no-underline invert-hover"
          >
            <span className="font-semibold">explore</span>
            <span className="text-sm opacity-75">
              {wordCount} / {categoryCount}
            </span>
          </Link>
        </li>

        <li className="border-b border-fg">
          <Link
            to="/export"
            className="flex items-baseline justify-between gap-3 px-2 py-2.5 no-underline invert-hover"
          >
            <span className="font-semibold">export</span>
            <span className="text-sm opacity-75">plain text</span>
          </Link>
        </li>
      </ul>
    </main>
  )
}
