import { useEffect, useLayoutEffect, useRef, useState } from 'react'
import { createPortal } from 'react-dom'
import { Link } from 'react-router'
import type { Tables } from '../lib/database.types'
import { wordUrl } from '../lib/wordUrl'
import { Glyph } from './Glyph'

interface InteractiveGlyphProps {
  word?: Tables<'words'>
  fallbackSpelling?: string | null
  glyphClassName?: string
  buttonClassName?: string
  open: boolean
  onToggle: () => void
  onClose: () => void
  popupAlign?: 'left' | 'right'
}

export function InteractiveGlyph({
  word,
  fallbackSpelling,
  glyphClassName = 'w-8 h-8',
  buttonClassName = 'p-0.5',
  open,
  onToggle,
  onClose,
  popupAlign = 'left',
}: InteractiveGlyphProps) {
  const buttonRef = useRef<HTMLButtonElement>(null)
  const popupRef = useRef<HTMLElement>(null)
  const [pos, setPos] = useState<{ left: number; top: number } | null>(null)
  const spelling = word?.spelling ?? fallbackSpelling ?? null

  useLayoutEffect(() => {
    if (!open) {
      setPos(null)
      return
    }

    function updatePosition() {
      const btn = buttonRef.current
      const pop = popupRef.current
      if (!btn || !pop) return

      const btnRect = btn.getBoundingClientRect()
      const popWidth = pop.offsetWidth
      const popHeight = pop.offsetHeight
      const margin = 16

      // Clamp within the 625px centered column or viewport (whichever is narrower)
      const colLeft = Math.max(margin, (window.innerWidth - 625) / 2 + margin)
      const colRight = Math.min(window.innerWidth - margin, (window.innerWidth + 625) / 2 - margin)

      let left = popupAlign === 'right' ? btnRect.right - popWidth : btnRect.left
      if (left + popWidth > colRight) {
        left = colRight - popWidth
      }
      if (left < colLeft) {
        left = colLeft
      }

      let top = btnRect.bottom + 6
      if (top + popHeight > window.innerHeight - margin && btnRect.top - popHeight - 6 >= margin) {
        top = btnRect.top - popHeight - 6
      }

      setPos({ left, top })
    }

    updatePosition()
    window.addEventListener('resize', updatePosition)
    window.addEventListener('scroll', updatePosition, true)
    return () => {
      window.removeEventListener('resize', updatePosition)
      window.removeEventListener('scroll', updatePosition, true)
    }
  }, [open, popupAlign])

  useEffect(() => {
    if (!open) return
    const onPointerDown = (e: PointerEvent) => {
      const target = e.target as Node
      if (
        buttonRef.current?.contains(target) ||
        popupRef.current?.contains(target)
      ) {
        return
      }
      onClose()
    }
    const onKeyDown = (e: KeyboardEvent) => {
      if (e.key === 'Escape') onClose()
    }
    document.addEventListener('pointerdown', onPointerDown)
    document.addEventListener('keydown', onKeyDown)
    return () => {
      document.removeEventListener('pointerdown', onPointerDown)
      document.removeEventListener('keydown', onKeyDown)
    }
  }, [open, onClose])

  const popupStyle: React.CSSProperties = pos
    ? { left: `${pos.left}px`, top: `${pos.top}px` }
    : { left: 0, top: 0, visibility: 'hidden' }

  const popupContent = open
    ? word
      ? (
          <Link
            ref={(el) => {
              popupRef.current = el
            }}
            to={wordUrl(word)}
            onClick={onClose}
            style={popupStyle}
            className="fixed z-[600] min-w-36 max-w-[min(240px,calc(100vw-32px))] rounded-[6px] border border-fg bg-bg px-2.5 py-1.5 text-left text-sm text-fg surface-hover"
          >
            {spelling && <div className="font-mono font-semibold">{spelling}</div>}
            {word.definition[0] && (
              <div className="text-sm leading-snug">{word.definition[0]}</div>
            )}
          </Link>
        )
      : (
          <div
            ref={(el) => {
              popupRef.current = el
            }}
            style={popupStyle}
            className="fixed z-[600] min-w-24 max-w-[min(240px,calc(100vw-32px))] rounded-[6px] border border-fg bg-bg px-2.5 py-1.5 text-left text-sm text-fg"
          >
            <div className="font-mono font-semibold">{spelling ?? ''}</div>
          </div>
        )
    : null

  return (
    <span className="inline-flex">
      <button
        ref={buttonRef}
        type="button"
        onClick={onToggle}
        className={`inline-flex items-center justify-center rounded-[6px] cursor-pointer surface-hover ${buttonClassName} ${
          open ? 'surface-active' : ''
        }`}
        aria-expanded={open}
      >
        {spelling ? (
          <Glyph spelling={spelling} className={glyphClassName} />
        ) : (
          <span
            className={`inline-flex items-center justify-center rounded-[4px] border border-fg ${glyphClassName}`}
          />
        )}
      </button>

      {popupContent && createPortal(popupContent, document.body)}
    </span>
  )
}
