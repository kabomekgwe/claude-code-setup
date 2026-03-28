---
paths:
  - "src/routes/**"
  - "svelte.config.*"
  - "**/*.svelte"
  - "**/*.svelte.ts"
  - "**/*.svelte.js"
---

# SvelteKit + Svelte 5 Rules

## Svelte 5 Runes (NOT Svelte 4)
- `$state()` for reactive state — NOT `let x = value`
- `$derived()` for computed values — NOT `$: x = expr`
- `$effect()` for side effects ONLY — NOT for deriving state
- `$props()` for component props — NOT `export let prop`
- `$bindable()` for two-way binding props
- `.svelte.ts` / `.svelte.js` extension for runes in non-component files

## Route Files
- `+page.svelte` for page components
- `+page.server.ts` for server-only load functions (DB queries, secrets)
- `+page.ts` for universal load functions (runs both server and client)
- `+layout.svelte` / `+layout.server.ts` for shared layouts
- `+server.ts` for API endpoints (GET, POST, PUT, DELETE)
- `+error.svelte` for error boundaries

## Data & Forms
- Use `load()` functions for data fetching — never `onMount` + fetch
- Form actions with `use:enhance` for progressive enhancement
- Return typed data from load — auto-typed via generated `$types`
- Use `$lib` alias for `src/lib/` imports

## Server Boundaries
- `src/lib/server/` is enforced as server-only at build time
- Import secrets, DB clients, and auth logic from `$lib/server/`
- Hooks in `hooks.server.ts`: `handle`, `handleFetch`, `handleError`
- Compose hooks with `sequence()` from `@sveltejs/kit/hooks`

## Anti-Patterns
- `$effect` to derive state (use `$derived`)
- `createEventDispatcher` (Svelte 4 — use callback props via `$props()`)
- Stores-first architecture (use reactive classes with `$state`)
- Fat route files (extract to `$lib/domains/` or `$lib/components/`)
- Skipping `use:enhance` on forms (breaks progressive enhancement)
- `onMount` for data fetching (use load functions)
