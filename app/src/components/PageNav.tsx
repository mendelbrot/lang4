import { Link } from 'react-router'

interface PageNavLink {
  to: string
  label: string
}

interface PageNavProps {
  prev?: PageNavLink | null
  next?: PageNavLink | null
  showPrevNext?: boolean
  className?: string
}

export function PageNav({
  prev,
  next,
  showPrevNext = false,
  className = '',
}: PageNavProps) {
  return (
    <nav
      className={`flex items-center justify-between gap-3 rounded-[6px] border border-fg px-3 py-2 text-[0.95rem] ${className}`}
      aria-label="page navigation"
    >
      <Link to="/" className="text-link">
        home
      </Link>
      {showPrevNext && (
        <>
          {prev ? (
            <Link to={prev.to} className="text-link">
              prev: {prev.label}
            </Link>
          ) : (
            <span className="text-fg-muted">prev</span>
          )}
          {next ? (
            <Link to={next.to} className="text-link">
              next: {next.label}
            </Link>
          ) : (
            <span className="text-fg-muted">next</span>
          )}
        </>
      )}
    </nav>
  )
}
