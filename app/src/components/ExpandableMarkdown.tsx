import { useLayoutEffect, useRef, useState } from 'react'
import { ChevronDown, ChevronUp } from 'lucide-react'
import { MarkdownRenderer } from './MarkdownRenderer'

interface ExpandableMarkdownProps {
  source: string
  className?: string
  framed?: boolean
  title?: string
}

export function ExpandableMarkdown({
  source,
  className = '',
  framed = true,
  title,
}: ExpandableMarkdownProps) {
  const [expanded, setExpanded] = useState(false)
  const [overflows, setOverflows] = useState(false)
  const contentRef = useRef<HTMLDivElement>(null)

  useLayoutEffect(() => {
    const el = contentRef.current
    if (!el || expanded) return
    const check = () => {
      setOverflows(el.scrollHeight > el.clientHeight + 1)
    }
    check()
    const observer = new ResizeObserver(check)
    observer.observe(el)
    return () => observer.disconnect()
  }, [source, expanded])

  if (!source.trim()) return null

  return (
    <div
      className={`${
        framed ? 'rounded-[6px] border border-fg bg-bg overflow-hidden' : ''
      } ${className}`}
    >
      {title && (
        <div className="border-b border-fg px-3.5 py-2 text-sm tracking-wider">
          {title}
        </div>
      )}
      <div
        onClick={!expanded && overflows ? () => setExpanded(true) : undefined}
        className={`px-3.5 py-3 ${!expanded && overflows ? 'cursor-pointer' : ''}`}
      >
        <div ref={contentRef} className={!expanded ? 'line-clamp-3' : ''}>
          <MarkdownRenderer source={source} />
        </div>
      </div>

      {overflows && (
        <button
          type="button"
          onClick={() => {
            if (expanded) {
              setExpanded(false)
              window.scrollTo({ top: 0 })
            } else {
              setExpanded(true)
            }
          }}
          aria-expanded={expanded}
          aria-label={expanded ? 'collapse description' : 'expand description'}
          className="flex w-full items-center justify-center border-t border-fg px-3 py-1.5 cursor-pointer surface-hover"
        >
          {expanded ? (
            <ChevronUp className="h-4 w-4" />
          ) : (
            <ChevronDown className="h-4 w-4" />
          )}
        </button>
      )}
    </div>
  )
}
