# Astro Project

## Stack
- Astro 5+ + TypeScript
- Content Collections for structured content
- Tailwind CSS v4
- React/Svelte/Vue for interactive islands
- MDX for content authoring
- Vitest + Playwright

## Project Structure
```
src/
├── pages/                    # File-based routes (.astro, .md, .mdx)
│   ├── index.astro           # Home (/)
│   ├── about.astro           # /about
│   ├── blog/
│   │   ├── index.astro       # /blog (list)
│   │   └── [slug].astro      # /blog/:slug (dynamic)
│   └── api/
│       └── posts.ts          # API endpoint
├── layouts/                  # Page layouts
│   └── BaseLayout.astro
├── components/               # UI components (.astro, .tsx, .svelte)
│   ├── Header.astro          # Static (zero JS)
│   └── SearchBar.tsx         # Interactive island (React)
├── content/                  # Content Collections
│   ├── config.ts             # Collection schemas (Zod)
│   └── blog/                 # Blog posts (MDX/MD)
├── lib/                      # Utilities
├── styles/                   # Global styles
astro.config.mjs              # Astro configuration
```

## Commands
- `npm run dev` — Dev server
- `npm run build` — Static build (or SSR)
- `npm run preview` — Preview build
- `npm run astro check` — Type checking

## Key Conventions
- Static by default — zero JS shipped unless you opt in
- `client:load` / `client:visible` / `client:idle` for interactive islands
- Content Collections with Zod schemas in `src/content/config.ts`
- Frontmatter in `.astro` files for data: `---\nconst data = await fetch(...)\n---`
- Use `.astro` components for static UI, framework components for interactivity
- `Astro.props` for component props, `Astro.params` for route params
- `getStaticPaths()` for dynamic routes in static mode

## Anti-Patterns
- Adding `client:*` directives to everything (defeats the purpose)
- Using React/Vue for static content (use .astro components)
- Not defining Content Collection schemas
- Ignoring static generation for content sites
