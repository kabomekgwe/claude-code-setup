---
paths:
  - "**/*.tsx"
  - "src/components/**"
  - "src/hooks/**"
  - "src/app/**"
  - "app/**"
---

# React Rules

## Components
- Functional components only with hooks
- Export named components (not default)
- One component per file (small helpers excepted)
- Props destructured in function signature with TypeScript interface

## State Management
- Local state: useState for component-specific state
- Server state: TanStack Query — never manually cache server data
- Shared state: Context or Zustand (not Redux unless already in project)
- URL state: search params for filterable/shareable UI state

## Hooks
- Custom hooks must start with `use` prefix
- Never call hooks conditionally or in loops
- useCallback for handlers passed to children (only when measured)
- useMemo for expensive computations only (measure first)

## Anti-Patterns
- No prop drilling >2 levels — use Context or composition
- No useEffect for derived state — compute during render
- No useEffect for event handlers — use handler directly
- No index as key in dynamic lists
- No storing derived state in useState
