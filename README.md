# Claude Code Setup

A company-wide [Claude Code](https://claude.ai/claude-code) configuration template. Copy into any project for standardized AI-assisted development with **46 agents**, **67 skills**, **23 rules**, **11 hooks**, and **17 framework templates**.

## Quick Start

### Option 1: Use as GitHub Template
1. Click **"Use this template"** → **"Create a new repository"**
2. Clone your new repo
3. Pick a framework template (see below) and copy its CLAUDE.md into your root
4. Start Claude Code: `claude`

### Option 2: Copy into existing project
```bash
# Clone the template
git clone https://github.com/kabomekgwe/claude-code-setup.git /tmp/claude-setup

# Copy into your project
cp -r /tmp/claude-setup/.claude/ ./your-project/.claude/
cp /tmp/claude-setup/CLAUDE.md ./your-project/
cp /tmp/claude-setup/.mcp.json ./your-project/
cp /tmp/claude-setup/CHANGELOG.md ./your-project/
cp /tmp/claude-setup/.worktreeinclude ./your-project/

# Add to your .gitignore
echo ".claude/settings.local.json" >> ./your-project/.gitignore
echo ".claude/agent-memory-local/" >> ./your-project/.gitignore
```

### Option 3: Degit (no git history)
```bash
npx degit kabomekgwe/claude-code-setup my-project
```

---

## What's Included

### Agents (46)

Specialized AI personas for every role on the team. Invoke with `@agent-name` or ask Claude to delegate.

| Category | Agents |
|----------|--------|
| **Development** | `frontend-dev`, `backend-dev`, `fullstack-dev`, `mobile-dev`, `api-developer` |
| **Framework** | `nextjs-dev`, `tanstack-start-dev`, `sveltekit-dev`, `mastra-dev`, `cloudflare-dev` |
| **Architecture** | `system-architect`, `solution-architect`, `database-architect` |
| **Quality** | `qa-engineer`, `test-automation-engineer`, `performance-tester`, `accessibility-tester` |
| **Security** | `security-auditor`, `penetration-tester`, `compliance-checker` |
| **DevOps/SRE** | `devops-engineer`, `sre-engineer`, `infrastructure-engineer`, `release-manager` |
| **Documentation** | `technical-writer`, `api-doc-writer`, `changelog-writer`, `documentation-reviewer` |
| **Review** | `code-reviewer`, `pr-reviewer`, `architecture-reviewer` |
| **Data** | `data-engineer`, `database-admin`, `migration-specialist` |
| **Design** | `ux-researcher`, `ui-designer` |
| **Product** | `product-analyst`, `requirements-analyst` |
| **Support** | `incident-responder`, `on-call-debugger`, `bug-triager` |
| **AI/ML** | `ml-engineer`, `prompt-engineer` |
| **Leadership** | `tech-lead`, `scrum-master`, `dependency-manager` |

### Skills / Slash Commands (67)

Type `/skill-name` in Claude Code to run any of these workflows:

| Category | Skills |
|----------|--------|
| **Git** | `/commit`, `/pr`, `/review` |
| **Testing** | `/test`, `/unit-test`, `/integration-test`, `/e2e-test`, `/snapshot-test`, `/coverage`, `/perf-test`, `/load-test`, `/api-test` |
| **Code Quality** | `/lint`, `/format`, `/type-check`, `/refactor`, `/optimize`, `/cleanup`, `/dead-code` |
| **Security** | `/security-scan`, `/audit-deps`, `/dependency-check`, `/license-check` |
| **Deploy & Release** | `/deploy`, `/release`, `/changelog`, `/version-bump`, `/rollback`, `/docker-build`, `/terraform-plan`, `/k8s-deploy` |
| **Database** | `/migrate-db`, `/seed-db`, `/backup-db` |
| **Documentation** | `/doc-api`, `/doc-component`, `/doc-architecture` |
| **Project Management** | `/sprint-plan`, `/standup`, `/retro`, `/estimate`, `/spec`, `/rfc` |
| **Incident** | `/bug-report`, `/incident`, `/postmortem` |
| **Setup** | `/onboard`, `/setup-dev`, `/health-check`, `/init`, `/env-check` |
| **Feature Lifecycle** | `/feature-start`, `/feature-done`, `/changelog-add` |
| **Misc** | `/debug`, `/profile`, `/feature-flag`, `/accessibility-audit`, `/i18n-check`, `/migrate`, `/diagram`, `/git-clean`, `/update-deps`, `/generate-types`, `/mock-api`, `/benchmark`, `/storybook` |

### Rules (23)

Path-specific coding rules that auto-load based on which files you're editing:

| Rule | Auto-loads for |
|------|----------------|
| `general.md` | Always loaded |
| `ai-usage-policy.md` | Always loaded |
| `feature-completion.md` | Always loaded |
| `frontend.md` | `*.tsx`, `*.jsx`, `components/` |
| `backend.md` | `services/`, `controllers/` |
| `api.md` | `api/`, `routes/` |
| `database.md` | `migrations/`, `*.sql`, `prisma/` |
| `security.md` | `auth/`, `middleware/auth*` |
| `tests.md` | `*.test.*`, `*.spec.*` |
| `react.md` | `*.tsx`, `hooks/`, `components/` |
| `nextjs.md` | `app/`, `next.config.*` |
| `sveltekit.md` | `*.svelte`, `svelte.config.*` |
| `tanstack-start.md` | `src/routes/`, `app.config.*` |
| `mastra.md` | `src/mastra/` |
| `cloudflare-workers.md` | `wrangler.*`, `src/` |
| `python.md` | `*.py`, `pyproject.toml` |
| `performance.md` | `api/`, `services/` |
| `accessibility.md` | `*.tsx`, `components/` |
| `infrastructure.md` | `Dockerfile*`, `*.tf`, `k8s/` |
| `ci-cd.md` | `.github/`, `Jenkinsfile*` |
| `mobile.md` | `ios/`, `android/`, `*.swift` |
| `config-files.md` | `*.config.*`, `tsconfig*` |
| `docs.md` | `*.md`, `docs/` |

### Hooks (11)

Automated guardrails that run on specific events:

| Hook | Event | What it does |
|------|-------|-------------|
| `protect-files.sh` | PreToolUse | Blocks deletion of `.env`, lockfiles, `.git/` |
| `check-secrets.sh` | PreToolUse | Scans for API keys, tokens, private keys |
| `enforce-e2e-tests.sh` | PreToolUse | **Blocks PR creation** without E2E tests |
| `validate-commit.sh` | PreToolUse | Enforces conventional commit format |
| `lint-on-edit.sh` | PostToolUse | Runs linter on edited files |
| `feature-completion-check.sh` | Stop | Checks changelog and E2E tests on finish |
| `notify.sh` | Stop | Desktop notification when done |
| `auto-format.sh` | — | Formats files by extension |
| `pre-deploy-check.sh` | — | Verifies deploy readiness |
| `validate-readonly-query.sh` | — | Blocks write SQL for read-only agents |
| `check-test-coverage.sh` | — | Enforces 80% line / 70% branch |

### Framework Templates (17)

Pick the template matching your stack. Each includes project structure, commands, conventions, and anti-patterns.

| Template | Stack |
|----------|-------|
| **nextjs** | Next.js 15 + React 19 + Tailwind v4 + shadcn/ui + Drizzle |
| **tanstack-start** | TanStack Start + Router + Vite + TanStack Query + Zod |
| **sveltekit** | SvelteKit 2 + Svelte 5 runes + Tailwind v4 + Drizzle |
| **mastra** | Mastra.ai + Zod + Vercel AI SDK + pgvector |
| **cloudflare-workers** | Hono + D1 + R2 + KV + Drizzle + wrangler |
| **remix** | Remix 2 + React 19 + Tailwind v4 + Drizzle |
| **astro** | Astro 5 + Content Collections + Tailwind + MDX |
| **expo** | Expo SDK 52 + Expo Router + NativeWind + TanStack Query |
| **nuxt** | Nuxt 3 + Vue 3 Composition API + Tailwind v4 + Drizzle |
| **fastapi** | FastAPI + Pydantic v2 + SQLAlchemy 2 + Alembic + uv |
| **django** | Django 5 + DRF + Celery + PostgreSQL + uv |
| **go-fiber** | Go Fiber v2 + GORM + PostgreSQL + Air |
| **electron** | Electron 30 + React + electron-vite + Tailwind |
| **spa** | React 19 + Vite + Tailwind v4 + TanStack Query/Router |
| **api** | Node.js + Hono + Drizzle + PostgreSQL + Zod |
| **cli** | Node.js + Commander.js + Chalk + tsup |
| **monorepo** | pnpm workspaces + Turborepo + shared configs |

---

## Feature Completion System

Every feature goes through a verified lifecycle:

```
/feature-start "add user profile"    ← Creates branch, E2E stub, changelog placeholder
       │
    ... build the feature ...
       │
/feature-done                        ← Runs full Definition of Done checklist
       │
       ├── ✅ Lint clean
       ├── ✅ Types clean
       ├── ✅ Unit tests pass
       ├── ✅ E2E tests exist AND pass     ← MANDATORY
       ├── ✅ Coverage meets thresholds
       ├── ✅ CHANGELOG.md updated          ← MANDATORY
       ├── ✅ Docs updated
       └── ✅ No secrets
       │
/pr                                  ← Hook enforces E2E + changelog
```

### E2E Tests — Non-Negotiable
- Every user-facing feature **must** have E2E tests
- The `enforce-e2e-tests` hook **blocks PR creation** without them
- `/feature-start` creates an E2E test stub so it's never forgotten
- Use `/e2e-test` to generate tests from a flow description

### Changelog — Required
- Every change **must** have a CHANGELOG.md entry
- Use `/changelog-add` for quick entries
- Keep a Changelog format under `## [Unreleased]`

---

## Customization

### Local settings (gitignored)
```bash
cp .claude/settings.local.json.example .claude/settings.local.json
# Edit with your personal overrides (env vars, extra permissions)
```

### Add project-specific rules
```bash
# Create .claude/rules/my-feature.md with paths frontmatter
```

### Add project-specific agents
```bash
# Create .claude/agents/my-agent.md with YAML frontmatter
```

### Add project-specific skills
```bash
# Create .claude/skills/my-skill/SKILL.md with YAML frontmatter
```

---

## Agent Teams

For complex tasks, spawn entire teams that work in parallel:

```bash
export CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS=1
```

| Team | When to use |
|------|-------------|
| Feature Dev | Full-stack features (4+ files) |
| Code Review | PR reviews, large changesets |
| Debug Squad | Complex bugs, production incidents |
| QA | Test coverage gaps, quality audits |
| Security | Security audits, compliance checks |
| DevOps | CI/CD, deployment, infrastructure |
| Docs | API docs, tutorials, architecture docs |

See `AGENT_TEAMS.md` for full reference.

---

## File Structure

```
.claude/
├── agents/          # 46 specialized AI agents
├── skills/          # 67 slash command workflows
├── rules/           # 23 path-specific coding rules
├── hooks/           # 11 automation scripts
├── templates/       # 17 framework starter templates
├── docs/            # Prompt guide and documentation
├── settings.json    # Shared permissions and hook config
└── README.md        # Internal setup documentation

CLAUDE.md            # Root project conventions
CHANGELOG.md         # Project changelog (Keep a Changelog)
AGENT_TEAMS.md       # Team spawning reference
.mcp.json            # MCP server configuration
.github/             # PR template, issue templates, CI workflow
.husky/              # Git hooks (pre-commit, commit-msg)
```

---

## License

MIT
