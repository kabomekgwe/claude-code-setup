# Next.js 15+ (App Router) Project

## Stack
- Next.js 15 + React 19 + TypeScript (strict)
- Tailwind CSS v4 + shadcn/ui components
- Drizzle ORM + PostgreSQL (or Prisma)
- better-auth (or next-auth) for authentication
- Zod for validation
- Vitest + React Testing Library for unit tests
- Playwright for E2E tests

## Project Structure
```
src/
├── app/                      # App Router (file-based routes)
│   ├── layout.tsx            # Root layout (required)
│   ├── page.tsx              # Home page (/)
│   ├── loading.tsx           # Global loading UI (Suspense)
│   ├── error.tsx             # Global error boundary
│   ├── not-found.tsx         # 404 page
│   ├── (marketing)/          # Route group (no URL impact)
│   │   ├── about/page.tsx
│   │   └── blog/page.tsx
│   ├── (app)/                # Authenticated app section
│   │   ├── layout.tsx        # App layout with sidebar/nav
│   │   ├── dashboard/page.tsx
│   │   └── settings/page.tsx
│   ├── api/                  # API route handlers
│   │   └── webhooks/route.ts
│   └── _components/          # Private folder (not routable)
├── components/               # Shared UI components
│   └── ui/                   # shadcn/ui components
├── lib/                      # Shared utilities
│   ├── db.ts                 # Database client
│   ├── auth.ts               # Auth configuration
│   └── utils.ts              # Helper functions
├── actions/                  # Server Actions
├── hooks/                    # Custom React hooks
├── types/                    # TypeScript type definitions
middleware.ts                 # Edge middleware (auth, redirects)
```

## Commands
- `npm run dev` — Development server (Turbopack)
- `npm run build` — Production build
- `npm run start` — Production server
- `npm run lint` — ESLint
- `npm run test` — Vitest unit tests
- `npm run test:e2e` — Playwright E2E tests
- `npm run db:migrate` — Run database migrations
- `npm run db:push` — Push schema changes
- `npx next typegen` — Generate route types

## Key Conventions

### Server vs Client Components
- ALL components are Server Components by default
- Add `'use client'` ONLY for: event handlers, useState/useEffect, browser APIs
- Push `'use client'` to leaf components (small interactive islands)
- Server Components can import Client Components (not vice versa)

### Data Fetching
- Fetch data directly in async Server Components (never useEffect)
- `fetch()` in Server Components is automatically deduplicated
- Use `React.cache()` for request-level memoization of DB calls
- Server Actions (`'use server'`) for mutations ONLY, not reads
- Always `revalidatePath()` or `revalidateTag()` after mutations

### Route Patterns
- `(group)` — Route group (organizational, no URL impact)
- `[param]` — Dynamic segment
- `[...slug]` — Catch-all segment
- `@slot` — Parallel route (named slot)
- `_folder` — Private folder (excluded from routing)

### Special Files
| File | Purpose |
|------|---------|
| page.tsx | Route UI (makes route accessible) |
| layout.tsx | Shared UI (preserves state) |
| loading.tsx | Instant loading UI (Suspense) |
| error.tsx | Error boundary |
| not-found.tsx | 404 within segment |
| route.ts | API endpoint (GET/POST/PUT/DELETE) |

### Performance
- Use `<Image>` component (never `<img>`)
- Use `<Link>` for client-side navigation
- `dynamic(() => import(...))` for heavy components
- `generateStaticParams` for static dynamic routes
- Metadata API for SEO (never manual `<head>`)

## Anti-Patterns
- Adding `'use client'` too early / too high in tree
- Fetching data client-side with useEffect
- Using Server Actions to read data (they're for mutations)
- Storing auth tokens in localStorage
- Calling Route Handlers from Server Components
- Not revalidating after Server Action mutations
- Using `getServerSideProps` / `getStaticProps` (Pages Router patterns)

## Deployment
- **Vercel**: zero-config, recommended
- **Self-hosted**: `next build && next start`, or `output: 'standalone'` for Docker
- **Docker**: use standalone output mode for minimal image
