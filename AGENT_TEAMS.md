# Agent Teams Reference

Agent teams allow multiple Claude Code agents to work in parallel on complex tasks. Enable with:
```bash
export CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS=1
```

## Available Teams

### Feature Development Team
**When:** Full-stack features spanning 4+ files
```
Spawn the feature-dev team to implement [feature description]
```
**Members:** fullstack-dev (lead), frontend-dev, backend-dev, test-automation-engineer

### Code Review Team
**When:** PR reviews, large changesets
```
Spawn the code-review team to review [PR number or branch]
```
**Members:** code-reviewer (lead), security-auditor, performance-tester, architecture-reviewer

### Debug Squad
**When:** Complex bugs, intermittent issues, production incidents
```
Spawn the debug squad to investigate [bug description]
```
**Members:** on-call-debugger (lead), sre-engineer, backend-dev

### Research Team
**When:** Architecture decisions, technology evaluation
```
Spawn the research team to evaluate [question or technology]
```
**Members:** system-architect (lead), solution-architect, security-auditor

### QA Team
**When:** Test coverage gaps, new test suites, quality audits
```
Spawn the QA team to test [module or feature]
```
**Members:** qa-engineer (lead), test-automation-engineer, performance-tester, accessibility-tester

### DevOps Team
**When:** CI/CD pipeline work, deployment, infrastructure
```
Spawn the devops team to [task]
```
**Members:** devops-engineer (lead), infrastructure-engineer, sre-engineer, release-manager

### Security Team
**When:** Security audits, compliance checks, vulnerability assessment
```
Spawn the security team to audit [target]
```
**Members:** security-auditor (lead), penetration-tester, compliance-checker

### Documentation Team
**When:** API docs, tutorials, architecture docs
```
Spawn the docs team to document [module or API]
```
**Members:** technical-writer (lead), api-doc-writer, changelog-writer

### Data Team
**When:** Database migrations, data pipelines, schema changes
```
Spawn the data team to [task]
```
**Members:** database-architect (lead), data-engineer, database-admin, migration-specialist

### AI/ML Team
**When:** AI features, prompt optimization, ML pipelines
```
Spawn the AI team to build [feature]
```
**Members:** prompt-engineer (lead), ml-engineer, backend-dev

### Refactoring Team
**When:** Large codebase migrations, pattern changes
```
Spawn the refactor team to migrate [target]
```
**Members:** architecture-reviewer (lead), code-reviewer, test-automation-engineer

## How Teams Work

1. **Team lead** coordinates work and creates task list
2. **Teammates** work in parallel on assigned tasks
3. All share a **task list** for coordination
4. Use **SendMessage** for team communication
5. Team lead synthesizes results and reports back

## Display Modes

- `auto` — Split panes in tmux, else in-process
- `tmux` — Force split panes (requires tmux or iTerm2)
- `in-process` — All in one terminal (Shift+Down to cycle)

```bash
claude --teammate-mode split-panes
```
