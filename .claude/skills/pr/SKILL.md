---
name: pr
description: Create a pull request with comprehensive description
argument-hint: "[base branch, default: main]"
disable-model-invocation: true
user-invocable: true
---

# Create Pull Request

1. Determine base branch from $ARGUMENTS (default: main)
2. Gather context:
   - `git log <base>..HEAD --oneline` — all commits
   - `git diff <base>...HEAD --stat` — files changed
   - `git diff <base>...HEAD` — full diff
3. Check remote tracking, push if needed: `git push -u origin HEAD`
4. Generate PR title: conventional commit format, under 70 chars
5. Generate body with HEREDOC:

```
## Summary
- 1-3 bullet points explaining what and why

## Changes
- Key changes grouped by area

## Test Plan
- [ ] Unit tests added/updated
- [ ] Integration tests pass
- [ ] Manual testing performed

## Breaking Changes
- List any, or "None"
```

6. Create: `gh pr create --title "..." --body "..."`
7. Link related issues if found in commits (Fixes #123)
8. Return the PR URL
