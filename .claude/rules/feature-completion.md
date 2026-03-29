# Feature Completion Requirements

Every feature, bug fix, or enhancement MUST satisfy ALL of these before being considered done.

## Definition of Done Checklist

### Code Quality
- [ ] Code follows project conventions (naming, structure, patterns)
- [ ] No lint errors (`/lint`)
- [ ] No type errors (`/type-check`)
- [ ] Functions under 20 lines, files under 300 lines
- [ ] No TODO/FIXME without ticket numbers

### Testing — ALL required
- [ ] Unit tests written and passing for new/changed functions
- [ ] Integration tests written and passing for new/changed API endpoints
- [ ] **E2E tests written and passing for every user-facing feature** (NON-NEGOTIABLE)
- [ ] Test coverage meets thresholds (80% line, 70% branch)
- [ ] Edge cases and error paths tested

### E2E Test Requirement (Mandatory)
Every feature that changes user-facing behavior MUST have at least one E2E test that:
- Navigates to the relevant page/screen
- Performs the user action (click, fill, submit)
- Asserts the expected outcome is visible
- Uses `data-testid` selectors
- Handles async operations (loading states, network requests)

If a feature has NO E2E test, it is NOT complete. Period.

### Documentation
- [ ] CHANGELOG.md updated with the change
- [ ] README updated if behavior/setup changed
- [ ] API docs updated if endpoints changed
- [ ] JSDoc/docstrings on new public functions

### Changelog Entry Required
Every feature/fix MUST add an entry to CHANGELOG.md under the `[Unreleased]` section:
```markdown
## [Unreleased]
### Added
- Description of new feature (#PR or ticket)
### Fixed
- Description of bug fix (#PR or ticket)
### Changed
- Description of change (#PR or ticket)
```

### Review
- [ ] Self-reviewed the diff
- [ ] No secrets or credentials in code
- [ ] No console.log/print statements left in
- [ ] Error handling is comprehensive

## Enforcement
- The `/feature-done` skill checks all of the above
- The `feature-completion-check` hook runs on Stop to verify
- PRs without E2E tests and changelog entries will be flagged
