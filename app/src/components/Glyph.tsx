import { useLexicon } from '../lib/lexicon'

const COORD_MAP: Record<string, number> = { '0': 10, '1': 50, '2': 90 }

const PAKALA_COORDS: [number, number, number, number][] = [
  [10, 15, 90, 10],
  [10, 90, 90, 90],
  [15, 15, 10, 90],
  [90, 10, 85, 80],
  [70, 15, 40, 47.5],
  [40, 47.5, 67.5, 52.5],
  [67.5, 52.5, 35, 90],
]

function parseSegment(seg: string): [number, number, number, number] | null {
  const [start, end] = seg.split('.')
  if (!start || !end || start.length !== 2 || end.length !== 2) return null
  const y1 = COORD_MAP[start[0]]
  const x1 = COORD_MAP[start[1]]
  const y2 = COORD_MAP[end[0]]
  const x2 = COORD_MAP[end[1]]
  if (y1 === undefined || x1 === undefined || y2 === undefined || x2 === undefined) {
    return null
  }
  return [x1, y1, x2, y2]
}

interface GlyphProps {
  spelling?: string | null
  special?: 'dash' | 'space' | 'pakala'
  className?: string
  ariaLabel?: string
}

export function Glyph({ spelling, special, className = 'w-11 h-11', ariaLabel }: GlyphProps) {
  const { phonemesByKey, vowels } = useLexicon()

  let coords: [number, number, number, number][] = []
  let label = ariaLabel ?? spelling ?? special ?? ''

  if (special === 'space') {
    coords = []
  } else if (special === 'dash') {
    coords = ['10.11', '12.11']
      .map(parseSegment)
      .filter((c): c is [number, number, number, number] => c !== null)
    label = ariaLabel ?? '.'
  } else if (special === 'pakala' || !spelling) {
    coords = PAKALA_COORDS
    label = ariaLabel ?? 'pakala'
  } else {
    const sp = spelling.trim().toLowerCase()
    const posChars: ['onset' | 'vowel' | 'coda', string][] = []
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
    }

    const segments: string[] = []
    let valid = posChars.length > 0
    for (const [pos, ch] of posChars) {
      const p = phonemesByKey.get(`${pos}:${ch}`)
      if (!p) {
        valid = false
        break
      }
      segments.push(...p.stroke_segments)
    }

    if (!valid) {
      coords = PAKALA_COORDS
      label = ariaLabel ?? `${spelling} (pakala)`
    } else {
      const endpoints = new Set<string>()
      for (const seg of segments) {
        const [a, b] = seg.split('.')
        if (a) endpoints.add(a)
        if (b) endpoints.add(b)
      }
      if (!endpoints.has('02') && !endpoints.has('12') && !endpoints.has('22')) {
        segments.push('12.21')
      }
      if (!endpoints.has('00') && !endpoints.has('10') && !endpoints.has('20')) {
        segments.push('01.10')
      }
      coords = segments
        .map(parseSegment)
        .filter((c): c is [number, number, number, number] => c !== null)
    }
  }

  return (
    <svg
      xmlns="http://www.w3.org/2000/svg"
      viewBox="0 0 100 100"
      className={`block shrink-0 ${className}`}
      role={special === 'space' ? undefined : 'img'}
      aria-hidden={special === 'space' ? true : undefined}
      aria-label={special === 'space' ? undefined : label}
    >
      <rect width="100" height="100" fill="var(--glyph-bg, var(--bg))" />
      <g stroke="var(--glyph-fg, var(--fg))" strokeWidth="6" strokeLinecap="round">
        {coords.map(([x1, y1, x2, y2], idx) => (
          <line key={idx} x1={x1} y1={y1} x2={x2} y2={y2} />
        ))}
      </g>
    </svg>
  )
}
