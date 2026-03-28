# TanStack Start Project

## Stack
- TanStack Start + TanStack Router + React 19 + TypeScript (strict)
- Vite for dev/build, Nitro for server
- Tailwind CSS v4 + shadcn/ui
- TanStack Query for server state
- Zod for validation (end-to-end type safety)
- Vitest + React Testing Library for unit tests
- Playwright for E2E tests

## Project Structure
```
src/
├── routes/                   # File-based routes (auto-generates routeTree.gen.ts)
│   ├── __root.tsx            # Root layout (wraps all routes)
│   ├── index.tsx             # Home page (/)
│   ├── about.tsx             # Static route (/about)
│   ├── posts/
│   │   ├── index.tsx         # Posts list (/posts)
│   │   └── $postId.tsx       # Dynamic route (/posts/:postId)
│   └── _authenticated/       # Layout route (no URL segment)
│       ├── route.tsx         # Layout component + auth guard
│       ├── dashboard.tsx
│       └── settings.tsx
├── components/               # Shared UI components
│   └── ui/                   # shadcn/ui components
├── lib/                      # Shared utilities
├── server/                   # Server-only code
│   ├── functions/            # Server functions (RPC)
│   └── db.ts                 # Database client
├── hooks/                    # Custom React hooks
├── types/                    # TypeScript types
├── routeTree.gen.ts          # AUTO-GENERATED — never edit
app.config.ts                 # TanStack Start config
vite.config.ts                # Vite configuration
```

## Commands
- `npm run dev` — Development server (Vite)
- `npm run build` — Production build (Nitro)
- `npm run start` — Run production server
- `npm run preview` — Preview production build
- `npm run test` — Run unit tests
- `npm run test:e2e` — Run E2E tests

## Key Conventions

### File-Based Routing
- `__root.tsx` — Root layout (required, wraps everything)
- `index.tsx` — Index route for directory
- `$param.tsx` — Dynamic segment (typed via createFileRoute)
- `_layout/` — Layout route (no URL segment, wraps children)
- Route tree is auto-generated in `routeTree.gen.ts` — NEVER edit this file

### Route Definition
```typescript
import { createFileRoute } from '@tanstack/react-router'

export const Route = createFileRoute('/posts/$postId')({
  validateSearch: z.object({ tab: z.enum(['details', 'comments']).optional() }),
  loader: async ({ params }) => fetchPost(params.postId),
  component: PostPage,
})

function PostPage() {
  const post = Route.useLoaderData()      // Fully typed
  const { tab } = Route.useSearch()       // Fully typed
  const { postId } = Route.useParams()    // Fully typed
}
```

### Server Functions (Type-Safe RPC)
```typescript
import { createServerFn } from '@tanstack/react-start'
import { z } from 'zod'

export const getPost = createServerFn()
  .validator(z.object({ id: z.string() }))
  .handler(async ({ data }) => {
    return db.query.posts.findFirst({ where: eq(posts.id, data.id) })
  })
```
- Bodies are stripped from client bundles automatically
- Always use `.validator()` with Zod for input validation
- Use in loaders or call directly from components

### End-to-End Type Safety
- Params, search params, loader data are ALL fully typed
- `Route.useLoaderData()`, `Route.useSearch()`, `Route.useParams()` infer types
- This is the framework's primary advantage over Next.js

## Anti-Patterns
- Editing `routeTree.gen.ts` (auto-generated, will be overwritten)
- Fetching data in useEffect instead of loaders
- Skipping `.validator()` on server functions (loses type safety)
- Not using TanStack Query for client-side cache management
- Over-relying on RSC patterns when loaders + Query suffice

## Deployment
- **Nitro adapters**: node (default), vercel, cloudflare-pages, netlify, deno
- Configure in `app.config.ts`: `server: { preset: 'vercel' }`
