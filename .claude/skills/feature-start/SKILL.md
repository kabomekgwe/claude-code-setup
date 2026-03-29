---
name: feature-start
description: Start a new feature with branch, test stubs, and changelog placeholder
argument-hint: "<feature-description>"
disable-model-invocation: true
user-invocable: true
---

# Start New Feature

Set up everything needed for a feature so completion is guaranteed.

## Steps

1. **Create feature branch**:
   - Parse $ARGUMENTS for a short kebab-case name
   - `git checkout -b feature/$ARGUMENTS`

2. **Create E2E test stub** (so it's never forgotten):
   - Determine where the feature's UI will be
   - Create `tests/e2e/{feature-name}.spec.ts` with a skeleton:
   ```typescript
   import { test, expect } from '@playwright/test'

   test.describe('Feature: {description}', () => {
     test('should {primary user flow}', async ({ page }) => {
       // TODO: Implement after feature is built
       test.skip()
     })

     test('should handle error case', async ({ page }) => {
       // TODO: Implement error scenario
       test.skip()
     })
   })
   ```

3. **Add CHANGELOG placeholder**:
   - Add to `## [Unreleased]` → `### Added`:
   ```
   - {feature description} (in progress)
   ```

4. **Create feature checklist file** `.feature-checklist.md` (gitignored):
   ```markdown
   # Feature: {description}
   Branch: feature/{name}
   Started: {date}

   ## Checklist
   - [ ] Implementation complete
   - [ ] Unit tests written and passing
   - [ ] E2E tests written and passing
   - [ ] Changelog entry finalized
   - [ ] Documentation updated
   - [ ] Code reviewed
   - [ ] /feature-done passes all checks
   ```

5. **Report**: branch created, E2E stub created, changelog placeholder added, checklist created
