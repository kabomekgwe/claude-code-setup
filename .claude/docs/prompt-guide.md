# How to Use Claude Code Effectively

## Be Specific
Bad: "Fix the bug"
Good: "Fix the login form — it submits empty when Enter is pressed without filling email"

## Provide Context
Bad: "Add authentication"
Good: "Add JWT auth to the Express API. We use PostgreSQL and bcrypt. Frontend is React with TanStack Query."

## State Constraints
Bad: "Optimize the database"
Good: "Optimize user search — 3s on 1M rows. Can add indexes but can't change schema."

## Using Agents
- `@code-reviewer` — after writing code
- `@security-auditor` — for auth/payment/user data code
- `@system-architect` — for design decisions
- `@test-automation-engineer` — for test writing
- `@on-call-debugger` — for investigating issues

## Key Skills
- `/commit` — smart conventional commits
- `/pr` — PR with auto-generated description
- `/test` — run test suite
- `/review` — code review
- `/health-check` — project health report
- `/security-scan` — security audit
- `/standup` — generate standup from git activity

## Tips
1. Let Claude read the code before modifying it
2. Work in small increments
3. Ask Claude to explain before large changes
4. Use plan mode for complex features
5. Run tests frequently
