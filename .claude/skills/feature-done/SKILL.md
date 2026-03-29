---
name: feature-done
description: Verify a feature meets all completion criteria — tests, changelog, docs, code quality
disable-model-invocation: true
user-invocable: true
---

# Feature Completion Verification

Run the full Definition of Done checklist for the current changes.

## Steps

### 1. Identify what changed
Run `git diff --stat` and `git diff --name-only` to list all changed files.
Categorize: source code, tests, docs, config, changelog.

### 2. Code Quality Checks
- [ ] Run `/lint` — report pass/fail
- [ ] Run `/type-check` — report pass/fail
- [ ] Check for TODO/FIXME without ticket numbers
- [ ] Check for console.log/print statements
- [ ] Check function lengths (flag >20 lines)

### 3. Test Checks (ALL required)
- [ ] Run `/test` — report pass/fail with counts
- [ ] **Check E2E tests exist** for every user-facing change:
  - For each changed page/route/component, verify a matching `.e2e.` or `.spec.` file exists
  - If missing, generate them with `/e2e-test`
  - E2E tests MUST cover: navigation, user action, expected outcome
- [ ] Check unit tests exist for new source files
- [ ] Run `/coverage` — report if below 80% line / 70% branch

### 4. Changelog Check
- [ ] CHANGELOG.md has an entry under `[Unreleased]` for this change
- [ ] Entry categorized correctly (Added/Changed/Fixed/Removed/Security)
- [ ] Entry includes ticket/PR reference

### 5. Documentation Check
- [ ] README updated if setup/behavior changed
- [ ] API docs updated if endpoints changed
- [ ] New public functions have JSDoc/docstrings

## Output

Print a table:
| Check | Status | Details |
|-------|--------|---------|
| Lint | ✅/❌ | X errors |
| Types | ✅/❌ | X errors |
| Unit Tests | ✅/❌ | X pass, Y fail |
| E2E Tests | ✅/❌ | Found/Missing for [files] |
| Coverage | ✅/⚠️/❌ | Line X%, Branch Y% |
| Changelog | ✅/❌ | Entry found/missing |
| Docs | ✅/⚠️ | Updated/needs review |
| Secrets | ✅/❌ | None found / ALERT |

If ANY check fails, list specific actions needed to complete the feature.
