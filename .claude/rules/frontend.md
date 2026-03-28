---
paths:
  - "src/components/**"
  - "src/pages/**"
  - "src/app/**"
  - "**/*.tsx"
  - "**/*.jsx"
  - "**/*.css"
  - "**/*.scss"
---

# Frontend Rules

- Functional components only — no class components
- All props typed with TypeScript interfaces (exported for reuse)
- No inline styles — use Tailwind CSS or CSS Modules
- All interactive elements must be keyboard accessible
- Images must have descriptive alt text (or role="presentation" for decorative)
- Use semantic HTML: nav, main, article, section, aside, header, footer
- Lazy load below-fold content and heavy components
- No `any` type — use proper TypeScript generics
- Components under 150 lines — extract when larger
- Export named components (not default) for better refactoring
- Use data-testid attributes for test selectors
- React.memo only when measured perf issue exists — not by default
- Prefer server components where possible (Next.js)
