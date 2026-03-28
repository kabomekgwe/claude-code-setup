---
paths:
  - "**/*.test.*"
  - "**/*.spec.*"
  - "**/__tests__/**"
  - "tests/**"
  - "test/**"
---

# Testing Rules

- One logical assertion per test
- Descriptive names: `it('should return 404 when user not found')`
- Arrange → Act → Assert pattern (separate with blank lines)
- Mock only external boundaries (APIs, databases, file system)
- Clean up test data in afterEach/teardown
- No test interdependencies — each test runs independently
- Use factories/builders for test data (not raw object literals)
- No console.log in tests
- Set reasonable timeouts
- Fix flaky tests immediately — never skip indefinitely
