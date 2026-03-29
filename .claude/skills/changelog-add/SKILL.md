---
name: changelog-add
description: Add a changelog entry for the current changes
argument-hint: "[added|changed|fixed|removed|security]"
disable-model-invocation: true
user-invocable: true
---

# Add Changelog Entry

1. **Check if CHANGELOG.md exists** — if not, create it with Keep a Changelog header:
```markdown
# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]
```

2. **Determine change type** from $ARGUMENTS or infer from git diff:
   - `added` — new features (feat commits)
   - `changed` — modifications to existing features (refactor)
   - `fixed` — bug fixes (fix commits)
   - `removed` — removed features
   - `security` — security fixes

3. **Generate entry** from recent commits or staged changes:
   - Read `git log --oneline` for recent commits
   - Read `git diff --stat` for changed files
   - Write concise, user-facing description

4. **Add to CHANGELOG.md** under `## [Unreleased]` → `### {Type}`:
```markdown
### Added
- New user registration with email verification (#123)
```

5. **Confirm** the entry was added correctly
