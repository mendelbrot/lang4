import { useMemo, useState } from 'react'
import { Link } from 'react-router'
import { useLexicon } from '../../lib/lexicon'
import { formatLanguageExport } from '../../lib/exportLanguage'

export function ExportPage() {
  const { snapshot, loading, error } = useLexicon()
  const [copied, setCopied] = useState(false)

  const exportText = useMemo(() => {
    if (!snapshot) return ''
    return formatLanguageExport(snapshot)
  }, [snapshot])

  async function handleCopy() {
    if (!exportText) return
    try {
      await navigator.clipboard.writeText(exportText)
      setCopied(true)
      window.setTimeout(() => setCopied(false), 2000)
    } catch {
      // clipboard API unavailable
    }
  }

  return (
    <main className="app-shell space-y-4">
      <div className="flex items-center justify-between gap-3 rounded-[6px] border border-fg px-3 py-2 text-sm">
        <Link to="/">home</Link>
        <button
          type="button"
          onClick={handleCopy}
          disabled={!exportText}
          className="rounded-[6px] border border-fg px-3 py-1 text-xs font-semibold cursor-pointer invert-hover disabled:opacity-35"
        >
          {copied ? 'copied' : 'copy all'}
        </button>
      </div>

      <h1 className="pb-1.5 text-[2rem] font-medium border-b border-fg">
        export
      </h1>

      {copied && (
        <p className="text-sm text-success">Copied plain-text export to clipboard.</p>
      )}
      {loading && <p className="text-sm opacity-75">loading...</p>}
      {error && <p className="text-sm text-error">{error}</p>}

      {exportText && (
        <pre className="w-full overflow-x-auto rounded-[6px] border border-fg p-3 font-mono text-xs leading-relaxed select-all whitespace-pre">
          {exportText}
        </pre>
      )}
    </main>
  )
}
