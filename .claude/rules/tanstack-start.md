---
paths:
  - "src/routes/**"
  - "app.config.*"
  - "routeTree.gen.ts"
---

# TanStack Start Rules

## File-Based Routing
- `__root.tsx` is the root layout — required, wraps all routes
- `index.tsx` for index routes in directories
- `$param.tsx` for dynamic segments (fully typed)
- `_layout/` prefix for layout routes (no URL segment)
- **NEVER edit `routeTree.gen.ts`** — it is auto-generated and will be overwritten

## Route Definitions
- Use `createFileRoute('/path')({...})` for all route definitions
- Loaders for data fetching — never useEffect for initial data
- `validateSearch` with Zod for typed search params
- `Route.useLoaderData()`, `Route.useSearch()`, `Route.useParams()` — all fully typed

## Server Functions
- Use `createServerFn()` for all server-side logic
- Always chain `.validator(zodSchema)` for input validation
- Chain `.handler(async ({ data }) => ...)` for implementation
- Server function bodies are automatically stripped from client bundles

## Type Safety
- TanStack Start provides full end-to-end type inference
- Params, search params, and loader data are all inferred — never manually type them
- Use `<Link to="/path" params={{...}} search={{...}}>` for type-safe navigation

## Anti-Patterns
- Editing routeTree.gen.ts manually
- useEffect for data fetching (use loaders)
- Skipping .validator() on server functions (loses type safety)
- Manually typing route params (use Route inference)
- Not using TanStack Query for client-side cache management
