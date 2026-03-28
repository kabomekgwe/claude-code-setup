---
name: e2e-test
description: Generate end-to-end tests using Playwright or Cypress
argument-hint: "<user-flow-description>"
user-invocable: true
---

# Generate E2E Tests

1. Design test for the user workflow described in $ARGUMENTS
2. Use Playwright (preferred) or Cypress (if already in project)
3. Structure each test:
   - **Setup**: login if needed, seed necessary data, navigate to starting page
   - **Actions**: click, fill, select — use `data-testid` selectors (not CSS)
   - **Assertions**: verify visible text, URL changes, success messages, UI state
   - **Teardown**: clean up test data if needed
4. Handle async: wait for network requests, loading spinners, element visibility
5. Test both happy path AND key error scenarios
6. Keep tests independent — no shared state between tests
7. Use Page Object Model for complex multi-page flows
8. Take screenshots on failure for debugging
