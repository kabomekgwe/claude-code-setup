# Company-Wide Development Standards

## Overview

This repository contains the company-wide Claude Code configuration. Teams copy the `.claude/` folder and `CLAUDE.md` into their projects to get standardized AI-assisted development.

## Tech Stack Conventions

Adapt these to your project's actual stack. The rules, agents, and skills are framework-agnostic.

## Coding Standards

### Naming Conventions
- **Files**: kebab-case (`user-service.ts`, `auth-middleware.py`)
- **Components**: PascalCase (`UserProfile.tsx`, `DataTable.vue`)
- **Functions/variables**: camelCase (JS/TS) or snake_case (Python)
- **Constants**: SCREAMING_SNAKE_CASE (`MAX_RETRY_COUNT`)
- **Database**: snake_case for tables and columns (`user_accounts.created_at`)
- **CSS classes**: kebab-case or Tailwind utility classes
- **Env vars**: SCREAMING_SNAKE_CASE (`DATABASE_URL`)

### Code Style
- Max line length: 100 characters
- Indentation: 2 spaces (JS/TS/CSS/YAML), 4 spaces (Python)
- Always use strict equality (`===` not `==`)
- Prefer `const` over `let`, never use `var`
- No magic numbers — extract into named constants
- Functions: max 20 lines, single responsibility
- If a function name needs "and", split it into two functions

### Principles
- **DRY**: Extract on 2nd occurrence. Never copy-paste logic.
- **KISS**: Simplest solution that works. If you can't explain it in 2 sentences, simplify.
- **YAGNI**: Build only what's required now. No speculative features.
- **SRP**: Each module/function does one thing well.
- **Boy Scout Rule**: Leave code better than you found it.

### Import Ordering
1. External packages (node_modules / pip packages)
2. Internal shared modules (`@/lib`, `@/utils`)
3. Relative imports (same feature/module)
4. Type-only imports (last)

Separate each group with a blank line.

## Git Workflow

### Branch Naming
```
feature/TICKET-123-short-description
fix/TICKET-456-bug-summary
chore/update-dependencies
docs/add-api-guide
refactor/extract-auth-service
```

### Commit Messages (Conventional Commits)
```
feat(auth): add OAuth2 login with Google
fix(api): handle null response from payment provider
docs(readme): update setup instructions
chore(deps): bump express to 4.19.2
refactor(users): extract validation into shared util
test(orders): add integration tests for checkout flow
perf(db): add index on orders.user_id
ci(deploy): add staging environment to pipeline
```

Format: `type(scope): description` — max 72 characters, imperative mood.

### Pull Request Requirements
- Title follows conventional commit format
- Description includes: Summary, Changes, Test Plan
- All CI checks pass (tests, lint, type-check, build)
- At least one approval from a code owner
- No unresolved comments
- Branch is up to date with target branch
- Never force push to `main`, `develop`, or `release/*`

## Architecture Principles

### Error Handling
- Use custom error classes with error codes
- Never swallow errors silently — always log or rethrow
- Return structured error responses from APIs:
  ```json
  { "error": { "code": "VALIDATION_ERROR", "message": "Email is required", "details": [...] } }
  ```
- Use try/catch at service boundaries, not around every line

### Logging
- Use structured JSON logging (not console.log in production)
- Levels: `debug` (dev only), `info` (normal ops), `warn` (recoverable), `error` (needs attention)
- Include context: request ID, user ID, operation name
- Never log secrets, tokens, passwords, or PII

### API Design
- RESTful with consistent resource naming (plural nouns: `/users`, `/orders`)
- Version all APIs (`/api/v1/`)
- Consistent response format: `{ data, meta, errors }`
- Use proper HTTP status codes (200, 201, 204, 400, 401, 403, 404, 409, 422, 500)
- Paginate all list endpoints (`?page=1&limit=20`)
- Rate limit all public endpoints

### Dependency Injection
- Services receive dependencies via constructor/parameters
- Never import singletons directly in business logic
- Use interfaces/types for dependencies (testability)

## Testing Requirements

### Coverage Thresholds
- Line coverage: 80% minimum
- Branch coverage: 70% minimum
- New code: must include tests

### Test Organization
- Colocate tests: `user-service.ts` → `user-service.test.ts`
- Naming: `describe('UserService', () => { it('should create user when valid data provided', ...) })`
- Pattern: Arrange → Act → Assert (AAA)
- One logical assertion per test

### Test Pyramid
- **Unit tests** (70%): Fast, isolated, mock external deps
- **Integration tests** (20%): Test module boundaries, real database
- **E2E tests** (10%): Critical user flows only, use data-testid selectors

### What NOT to Test
- Framework internals, third-party library behavior
- Simple getters/setters with no logic
- Private methods (test through public API)

## Security

### Non-Negotiable Rules
- NEVER commit secrets, API keys, or credentials to git
- NEVER use string concatenation for SQL — use parameterized queries only
- NEVER trust user input — validate and sanitize at system boundaries
- NEVER expose internal error details to API consumers
- NEVER store passwords in plain text — use bcrypt (min 12 rounds)
- NEVER disable HTTPS in production

### OWASP Top 10 Compliance
- Input validation on all API endpoints (use Zod, Joi, Pydantic)
- Output encoding to prevent XSS
- CSRF tokens for state-changing requests
- Rate limiting on authentication endpoints
- Security headers: HSTS, CSP, X-Content-Type-Options, X-Frame-Options
- Dependency scanning in CI pipeline

## Performance

- Avoid N+1 queries — use eager loading or batching
- Paginate all list endpoints (max 100 items per page)
- Cache appropriately with clear invalidation strategy
- Set query timeouts (30s for user-facing, 5m for background)
- Use database connection pooling
- Lazy load below-fold content and non-critical resources
- Monitor bundle size — set CI budgets

## Documentation

- All public APIs must have documentation (OpenAPI/JSDoc/docstrings)
- Complex business logic needs inline comments explaining WHY, not WHAT
- Every package/module needs a README
- CHANGELOG updated for every release (Keep a Changelog format)
- Architecture decisions recorded as ADRs in `docs/adr/`

## Available Tools

### Agents (`@agent-name` or via Agent tool)
See `.claude/agents/` for 37 specialized agents covering development, architecture, QA, security, DevOps, documentation, review, data, design, product, support, and AI/ML.

### Skills (slash commands)
See `.claude/skills/` for 52 workflow commands. Key ones:
- `/commit` — Create conventional commit
- `/pr` — Create pull request with description
- `/test` — Run test suite
- `/review` — Code review
- `/deploy` — Deploy to environment
- `/security-scan` — Security audit
- `/health-check` — Project health report

### Rules
See `.claude/rules/` for path-specific coding rules that auto-load based on which files you're editing.

### Hooks
See `.claude/hooks/` for automated guardrails (secret scanning, file protection, commit validation, auto-linting).
