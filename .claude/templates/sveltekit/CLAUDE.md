# SvelteKit 2+ (Svelte 5) Project

## Stack
- SvelteKit 2 + Svelte 5 (runes) + TypeScript
- Tailwind CSS v4
- Drizzle ORM + PostgreSQL (or Prisma)
- Zod for validation
- Vitest for unit tests
- Playwright for E2E tests

## Project Structure
```
src/
├── routes/                   # File-based routes
│   ├── +layout.svelte        # Root layout
│   ├── +layout.server.ts     # Root layout server load
│   ├── +page.svelte          # Home page (/)
│   ├── +page.server.ts       # Home server load function
│   ├── +error.svelte         # Error page
│   ├── about/
│   │   └── +page.svelte      # /about
│   ├── posts/
│   │   ├── +page.svelte      # /posts (list)
│   │   ├── +page.server.ts   # Server load for posts
│   │   └── [id]/
│   │       ├── +page.svelte  # /posts/:id
│   │       └── +page.server.ts
│   ├── api/
│   │   └── webhooks/
│   │       └── +server.ts    # API endpoint
│   └── (auth)/               # Route group
│       ├── login/+page.svelte
│       └── register/+page.svelte
├── lib/                      # Shared code ($lib alias)
│   ├── components/           # Shared UI components
│   ├── server/               # Server-only code (enforced at build)
│   │   ├── db.ts             # Database client
│   │   └── auth.ts           # Auth logic
│   ├── utils.ts              # Shared utilities
│   └── types.ts              # Shared types
├── hooks.server.ts           # Server hooks (handle, handleFetch, handleError)
├── hooks.client.ts           # Client hooks (handleError)
├── app.d.ts                  # App type declarations (Locals, Error, PageData)
├── app.html                  # HTML template
svelte.config.js              # SvelteKit configuration
vite.config.ts                # Vite configuration
```

## Commands
- `npm run dev` — Development server (Vite)
- `npm run build` — Production build
- `npm run preview` — Preview production build
- `npm run check` — svelte-check (type checking)
- `npm run test` — Vitest unit tests
- `npx playwright test` — Playwright E2E tests
- `npm run lint` — ESLint + Prettier

## Key Conventions

### Svelte 5 Runes (NOT Svelte 4 patterns)
```svelte
<script lang="ts">
  // State (replaces `let x = 0`)
  let count = $state(0)

  // Derived (replaces `$: doubled = count * 2`)
  let doubled = $derived(count * 2)

  // Effects (replaces `$: { sideEffect() }`)
  $effect(() => { console.log(count) })

  // Props (replaces `export let name`)
  let { name, onUpdate }: { name: string; onUpdate: (v: string) => void } = $props()
</script>
```

### Route Files
| File | Purpose |
|------|---------|
| +page.svelte | Page component |
| +page.ts | Universal load function (runs server + client) |
| +page.server.ts | Server-only load function |
| +layout.svelte | Layout component |
| +layout.server.ts | Layout server load |
| +server.ts | API endpoint (GET, POST, PUT, DELETE) |
| +error.svelte | Error boundary |

### Data Loading
- `+page.server.ts` for server-only data (DB queries, secrets)
- `+page.ts` for universal data (runs both sides)
- Return typed data from `load()` — auto-typed via `$types`
- Form actions for mutations with progressive enhancement (`use:enhance`)

### Hooks (hooks.server.ts)
```typescript
import type { Handle } from '@sveltejs/kit'
export const handle: Handle = async ({ event, resolve }) => {
  event.locals.user = await getUser(event.cookies)
  return resolve(event)
}
```
- `handle` — intercept every request (auth, headers, logging)
- `handleFetch` — modify internal fetch calls
- `handleError` — custom error handling
- Compose with `sequence()` from `@sveltejs/kit/hooks`

### Key Patterns
- `$lib` alias for `src/lib/` imports
- `$lib/server/` enforced as server-only at build time
- `app.d.ts` extends `App.Locals`, `App.Error`, `App.PageData`
- `.svelte.ts` / `.svelte.js` for runes in non-component files

## Anti-Patterns
- Using `$effect` to derive state (use `$derived` instead)
- Using `createEventDispatcher` (Svelte 4 — use callback props)
- Stores-first architecture (use reactive classes with $state)
- Fat route files (extract logic to `$lib/domains/`)
- Skipping `use:enhance` on forms (loses progressive enhancement)
- Using `onMount` for data fetching (use load functions)

## Deployment
- `adapter-auto` — auto-detect (Vercel, Netlify, Cloudflare)
- `adapter-node` — Node.js server
- `adapter-static` — Static site generation (SSG)
- `adapter-cloudflare` — Cloudflare Workers/Pages
- `adapter-vercel` — Vercel with edge/serverless options
