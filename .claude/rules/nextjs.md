---
paths:
  - "app/**"
  - "src/app/**"
  - "next.config.*"
  - "middleware.ts"
  - "src/actions/**"
  - "src/middleware.*"
---

# Next.js App Router Rules

## Server Components (Default)
- ALL components are Server Components unless explicitly marked `'use client'`
- `'use client'` ONLY for: event handlers, useState/useEffect, browser APIs
- Push `'use client'` to leaf components — never on layouts or pages unless necessary
- Server Components CAN import Client Components (not vice versa — use children pattern)

## Data Fetching
- Fetch data directly in async Server Components — never useEffect for initial data
- `React.cache()` for request-level memoization of database calls
- Server Actions (`'use server'`) for mutations ONLY — never for reading data
- Always `revalidatePath()` or `revalidateTag()` after Server Action mutations
- Use `cache: 'force-cache'` for static, `cache: 'no-store'` for dynamic, `next: { revalidate: N }` for ISR

## Special File Conventions
- `page.tsx` makes route accessible — `layout.tsx` wraps children (preserves state)
- `loading.tsx` = Suspense boundary — `error.tsx` = Error boundary
- `not-found.tsx` for 404 — `route.ts` for API endpoints
- `(group)` for organization — `[param]` for dynamic — `_folder` for private

## Components & Performance
- Use `<Image>` component (never raw `<img>`) for automatic optimization
- Use `<Link>` for client-side navigation (never raw `<a>` for internal links)
- `dynamic(() => import(...))` for heavy components (lazy loading)
- `generateStaticParams` for static generation of dynamic routes
- Metadata API for SEO (never manual `<head>` tags)

## Anti-Patterns
- `'use client'` on layout or page components that don't need interactivity
- useEffect for data fetching (use Server Components or loaders)
- Server Actions for reads (they're POST requests — use Server Components)
- Calling Route Handlers from Server Components (call DB directly)
- localStorage/sessionStorage for auth tokens (use cookies via middleware)
- Not revalidating after mutations
