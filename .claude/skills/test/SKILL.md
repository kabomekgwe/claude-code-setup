---
name: test
description: Run the project test suite and report results
argument-hint: "[file pattern or test name]"
disable-model-invocation: true
user-invocable: true
---

# Run Tests

1. **Detect test framework** from config:
   - `vitest.config.*` or `vitest` in package.json → `npx vitest run`
   - `jest.config.*` or `jest` in package.json → `npx jest`
   - `pytest.ini` or `[tool.pytest]` in pyproject.toml → `python -m pytest`
   - `playwright.config.*` → `npx playwright test`
   - `cypress.config.*` → `npx cypress run`

2. **Run tests**:
   - If $ARGUMENTS provided, pass as filter: `npx vitest run $ARGUMENTS`
   - Otherwise run full suite with verbose output

3. **Report results**:
   - Total: X tests (Y passed, Z failed, W skipped)
   - Failed test names with file:line locations
   - Error messages for each failure
   - Execution time
   - Suggest fixes for common failure patterns
