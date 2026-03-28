# Claude Code Company Setup

This `.claude/` folder contains the company-wide Claude Code configuration. Copy it into any project repository to get standardized AI-assisted development.

## Quick Start

1. Copy `.claude/` folder and `CLAUDE.md` to your project root
2. Copy `.mcp.json` to your project root (customize MCP servers for your stack)
3. Copy `.worktreeinclude` to your project root
4. Add `.claude/settings.local.json` and `.claude/agent-memory-local/` to your `.gitignore`
5. Optionally create `.claude/settings.local.json` from the example template for local overrides
6. Start Claude Code in your project: `claude`

## What's Included

### Agents (37 specialized AI personas)
Located in `.claude/agents/`. Each agent has a specific role and expertise.

**Invoke agents:**
- Type `@agent-name` followed by your request
- Or ask Claude: "Use the code-reviewer agent to review my changes"

| Category | Agents |
|----------|--------|
| Development | frontend-dev, backend-dev, fullstack-dev, mobile-dev, api-developer |
| Architecture | system-architect, solution-architect, database-architect |
| Quality | qa-engineer, test-automation-engineer, performance-tester, accessibility-tester |
| Security | security-auditor, penetration-tester, compliance-checker |
| DevOps/SRE | devops-engineer, sre-engineer, infrastructure-engineer, release-manager |
| Documentation | technical-writer, api-doc-writer, changelog-writer |
| Review | code-reviewer, pr-reviewer, architecture-reviewer |
| Data | data-engineer, database-admin, migration-specialist |
| Design | ux-researcher, ui-designer |
| Product | product-analyst, requirements-analyst |
| Support | incident-responder, on-call-debugger, bug-triager |
| AI/ML | ml-engineer, prompt-engineer |

### Skills (52 slash commands)
Located in `.claude/skills/`. Each skill is a reusable workflow.

**Invoke skills:** Type `/skill-name` in Claude Code.

**Key skills:**
- `/commit` — Create conventional commit
- `/pr` — Create pull request with description
- `/test` — Run test suite
- `/review` — Code review
- `/deploy` — Deploy to environment
- `/security-scan` — Security audit
- `/health-check` — Project health report
- `/standup` — Generate standup update
- `/spec` — Generate technical specification
- `/debug` — Systematic debugging

### Rules (14 path-specific)
Located in `.claude/rules/`. Rules auto-load based on which files you're editing.

- **general.md** — Always loaded (error handling, logging, git workflow)
- **frontend.md** — Loaded for *.tsx, *.jsx, components/
- **backend.md** — Loaded for services/, controllers/
- **api.md** — Loaded for api/, routes/
- **database.md** — Loaded for migrations/, *.sql, prisma/
- **security.md** — Loaded for auth/, middleware/auth*
- **tests.md** — Loaded for *.test.*, *.spec.*
- And more...

### Hooks (9 automation scripts)
Located in `.claude/hooks/`. Hooks run automatically on specific events.

- **protect-files.sh** — Prevents deletion of .env, lockfiles, .git/
- **check-secrets.sh** — Scans for accidentally committed secrets
- **validate-commit.sh** — Enforces conventional commit format
- **lint-on-edit.sh** — Auto-lints files after edits
- **notify.sh** — Desktop notification when tasks complete
- And more...

### Settings
- **settings.json** — Shared project permissions, hooks, and environment (committed)
- **settings.local.json** — Personal overrides (gitignored)

### MCP Servers
- **.mcp.json** — Pre-configured for GitHub, Postgres, Sentry, Playwright

## Customization

### Add local settings
Create `.claude/settings.local.json` (gitignored):
```json
{
  "env": {
    "DATABASE_URL": "postgresql://localhost:5432/mydb"
  }
}
```

### Add project-specific rules
Create new `.md` files in `.claude/rules/` with path frontmatter:
```yaml
---
paths:
  - "src/my-feature/**"
---
# My Feature Rules
- Specific rules for this feature area
```

### Add project-specific agents
Create new `.md` files in `.claude/agents/`:
```yaml
---
name: my-agent
description: When to use this agent
tools: Read, Write, Edit, Bash, Grep, Glob
model: sonnet
---
Your agent instructions here.
```

### Add project-specific skills
Create new directories in `.claude/skills/my-skill/SKILL.md`:
```yaml
---
name: my-skill
description: What this skill does
user-invocable: true
---
Your skill instructions here.
```

## File Visibility

| File/Directory | Git Status | Purpose |
|---------------|------------|---------|
| `.claude/settings.json` | Committed | Shared team settings |
| `.claude/settings.local.json` | Gitignored | Personal overrides |
| `.claude/agents/` | Committed | Shared agent definitions |
| `.claude/skills/` | Committed | Shared skill definitions |
| `.claude/rules/` | Committed | Shared coding rules |
| `.claude/hooks/` | Committed | Shared automation scripts |
| `.claude/agent-memory-local/` | Gitignored | Personal agent memory |
| `CLAUDE.md` | Committed | Project instructions |
| `.mcp.json` | Committed | MCP server config |
