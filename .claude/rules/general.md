# General Development Rules

- Use custom error classes with error codes — never throw generic Error
- Log with structured JSON: `{ level, message, context, timestamp }`
- Use environment variables for all configuration — never hardcode URLs, ports, credentials
- Follow conventional commits for all git messages
- Never leave TODO/FIXME without a ticket: `// TODO(TICKET-123): description`
- All public functions must have JSDoc/docstring documentation
- Prefer composition over inheritance
- Keep functions pure when possible (no side effects)
- Use meaningful variable names — no single letters except loop counters
- Handle all promise rejections and async errors
- Max function length: 20 lines — extract helper functions if longer
- Max file length: 300 lines — split into modules if longer
- No commented-out code — delete it (git has history)
- Prefer early returns over deep nesting — use guard clauses
- DRY: extract on 2nd occurrence, never copy-paste logic
