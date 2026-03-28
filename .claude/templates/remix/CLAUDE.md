# Remix Project

## Stack
- Remix 2+ + React 19 + TypeScript (strict)
- Tailwind CSS v4 + shadcn/ui
- Drizzle ORM + PostgreSQL
- Zod for validation
- Vitest + Playwright

## Project Structure
```
app/
├── routes/                   # File-based routes (flat or nested)
│   ├── _index.tsx            # Home (/)
│   ├── about.tsx             # /about
│   ├── posts._index.tsx      # /posts (list)
│   ├── posts.$id.tsx         # /posts/:id
│   └── api.webhooks.ts       # /api/webhooks (resource route)
├── components/               # Shared UI components
├── lib/                      # Utilities, DB client, auth
├── models/                   # Data models (server-side)
├── hooks/                    # Custom React hooks
├── types/                    # TypeScript types
public/                       # Static assets
```

## Commands
- `npm run dev` — Dev server (Vite)
- `npm run build` — Production build
- `npm run start` — Production server
- `npm run lint` — ESLint
- `npm run test` — Vitest
- `npm run test:e2e` — Playwright

## Key Conventions
- Loaders for GET data: `export async function loader({ request, params }) { ... }`
- Actions for mutations: `export async function action({ request }) { ... }`
- `useLoaderData()` and `useActionData()` for typed data access
- Forms with `<Form method="post">` for progressive enhancement
- `useFetcher()` for non-navigation mutations
- Nested routes with `<Outlet />` for layout composition
- `throw new Response()` for error boundaries
- Headers, meta, links exports per route

## Anti-Patterns
- useEffect for data fetching (use loaders)
- Client-side state for server data (use loaders + revalidation)
- Not using `<Form>` (breaks progressive enhancement)
- Putting all routes in one flat file (use nested routing)
