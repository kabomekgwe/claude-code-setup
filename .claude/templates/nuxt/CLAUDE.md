# Nuxt 3+ Project

## Stack
- Nuxt 3 + Vue 3 (Composition API) + TypeScript
- Tailwind CSS v4
- Drizzle ORM + PostgreSQL (via Nitro server)
- Zod for validation
- Vitest + Playwright

## Project Structure
```
app/                          # App directory (Nuxt 4 convention)
├── pages/                    # File-based routes
│   ├── index.vue             # Home (/)
│   ├── about.vue             # /about
│   └── posts/
│       ├── index.vue         # /posts
│       └── [id].vue          # /posts/:id
├── components/               # Auto-imported components
│   └── AppHeader.vue
├── composables/              # Auto-imported composables (hooks)
│   └── useAuth.ts
├── layouts/                  # Page layouts
│   └── default.vue
server/
├── api/                      # Server API routes
│   └── posts/
│       ├── index.get.ts      # GET /api/posts
│       └── index.post.ts     # POST /api/posts
├── middleware/                # Server middleware
├── utils/                    # Server utilities
└── database/                 # DB schema, migrations
utils/                        # Shared utilities (auto-imported)
types/                        # TypeScript types
nuxt.config.ts                # Nuxt configuration
```

## Commands
- `npm run dev` — Dev server (Nitro)
- `npm run build` — Production build
- `npm run preview` — Preview build
- `npm run lint` — ESLint
- `npm run test` — Vitest
- `npm run test:e2e` — Playwright

## Key Conventions
- Composition API with `<script setup lang="ts">`
- Auto-imports: components, composables, utils (no manual imports needed)
- `useFetch()` / `useAsyncData()` for data fetching (SSR-safe)
- Server routes in `server/api/` with method suffixes (.get.ts, .post.ts)
- `defineEventHandler()` for server routes
- Layouts via `<NuxtLayout>`, pages via `<NuxtPage>`
- Middleware: `defineNuxtRouteMiddleware()` for auth guards

## Anti-Patterns
- Options API (use Composition API with script setup)
- Manual imports for auto-imported modules
- Client-side data fetching with onMounted + fetch (use useFetch)
- Not using server routes for backend logic
