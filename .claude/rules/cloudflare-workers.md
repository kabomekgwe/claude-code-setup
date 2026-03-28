---
paths:
  - "wrangler.*"
  - "src/**"
  - "worker.*"
---

# Cloudflare Workers Rules

## Router & Bindings
- Use Hono as the router framework: `new Hono<{ Bindings: Env }>()`
- Access bindings via `c.env.BINDING_NAME` — never `process.env`
- Run `npx wrangler types` to auto-generate Env type — NEVER hand-write it
- Define bindings in `wrangler.jsonc` with proper typing

## Database (D1 + Drizzle)
- Schema in `src/db/schema.ts` using Drizzle SQLite schema
- Migrations via `drizzle-kit generate` → `wrangler d1 migrations apply`
- Access D1 via `drizzle(c.env.DB)` in route handlers
- Use prepared statements for repeated queries

## Runtime Constraints
- No `process.env` — doesn't exist in Workers runtime
- No global mutable state — resets between requests
- No `node:fs` or other filesystem APIs
- 128 MB memory limit per isolate
- Always `await` promises — floating promises cause unpredictable behavior
- `crypto.randomUUID()` for randomness — never `Math.random()` for security

## Performance
- Stream large responses — don't buffer into memory
- Use bindings directly (D1, R2, KV) — never REST APIs for Cloudflare services
- Cache with KV or Cache API for repeated reads
- Keep cold start overhead low (small bundles, minimal top-level work)

## Testing
- Use `@cloudflare/vitest-pool-workers` — tests run in actual Workers runtime
- Access bindings in tests via `import { env } from 'cloudflare:test'`
- Test with real D1/R2/KV bindings in test environment

## Anti-Patterns
- `process.env.X` (use `c.env.X`)
- Global mutable state (e.g., `const cache = new Map()` at top level)
- Buffering entire request/response bodies for large payloads
- `passThroughOnException()` in production
- Hand-writing Env types (use `wrangler types`)
- Using fetch() to call Cloudflare services when bindings exist
