import { useMemo } from 'react'
import { Copy } from 'lucide-react'
import { useLexicon } from '../../lib/lexicon'
import { formatLanguageExport } from '../../lib/exportLanguage'
import { PageNav } from '../../components/PageNav'

export function ExportPage() {
  const { snapshot, loading, error } = useLexicon()

  const exportText = useMemo(() => {
    if (!snapshot) return ''
    return formatLanguageExport(snapshot)
  }, [snapshot])

  async function handleCopy() {
    if (!exportText) return
    try {
      await navigator.clipboard.writeText(exportText)
    } catch {
      // clipboard API unavailable
    }
  }

  return (
    <main className="mx-auto flex h-[100dvh] max-w-[625px] flex-col px-4 py-4">
      <PageNav className="mb-5 shrink-0" />

      <h1 className="mb-4 shrink-0 pb-1.5 text-[2rem] font-medium border-b border-fg">
        export
      </h1>

      {loading && <p className="text-sm text-fg-muted">loading...</p>}
      {error && <p className="text-sm text-error">{error}</p>}

      {exportText && (
        <div className="flex min-h-0 flex-1 flex-col rounded-[6px] border border-fg overflow-hidden">
          <div className="flex shrink-0 items-center justify-end border-b border-fg px-2 py-1.5">
            <button
              type="button"
              onClick={handleCopy}
              aria-label="copy export to clipboard"
              title="copy"
              className="inline-flex h-8 w-8 items-center justify-center cursor-pointer icon-btn"
            >
              <Copy className="h-4 w-4" />
            </button>
          </div>
          <pre className="m-0 min-h-0 flex-1 overflow-auto p-3 font-mono text-xs leading-relaxed whitespace-pre">
            {exportText}
          </pre>
        </div>
      )}

      <PageNav className="mt-5 shrink-0" />
    </main>
  )
}
