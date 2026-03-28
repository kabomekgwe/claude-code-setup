---
name: review
description: Review code changes for quality, security, and best practices
argument-hint: "[file, PR number, or branch]"
user-invocable: true
context: fork
agent: code-reviewer
---

# Code Review

If $ARGUMENTS is a PR number: `gh pr diff $ARGUMENTS`
If $ARGUMENTS is a file: read the file directly
Otherwise: `git diff` for unstaged, `git diff --staged` for staged

## Review Checklist

### Security (highest priority)
- No hardcoded secrets or credentials
- Input validated on all external data
- No SQL injection (string concatenation in queries)
- No XSS (unescaped user output)
- Auth/authorization checks present

### Code Quality
- Functions small and focused (SRP, max 20 lines)
- No duplication (DRY)
- Clear naming
- Comprehensive error handling (no swallowed errors)
- No magic numbers or strings

### Performance
- No N+1 queries
- Appropriate caching
- Pagination on list endpoints

### Testing
- New code has corresponding tests
- Edge cases covered

## Output Format
Group by severity with file:line references:
- **Critical** (must fix): security, data loss, crashes
- **Warning** (should fix): performance, missing error handling
- **Suggestion** (consider): style, alternatives, optimizations
