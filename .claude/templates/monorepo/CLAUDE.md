# Monorepo Project
## Stack
pnpm workspaces + Turborepo + Shared TypeScript + Shared ESLint + Per-package Vitest
## Commands
pnpm install, pnpm run build, pnpm run test, pnpm run dev --filter=<package>, pnpm run lint
## Structure
packages/ (shared libs), apps/ (applications), tooling/ (shared configs)
## Conventions
Each package: own package.json, tsconfig.json, tests. Internal deps: "workspace:*"
