---
name: integration-test
description: Generate integration tests for API endpoints or module interactions
argument-hint: "<file-path or endpoint>"
user-invocable: true
---

# Generate Integration Tests

1. Identify the target from $ARGUMENTS: API endpoint, service, or module boundary
2. Generate tests verifying:
   - **Request/Response**: correct status codes, response body shape, headers
   - **Database**: data correctly persisted and retrieved
   - **Middleware chain**: auth, validation, error handling work together
   - **Service integration**: services communicate correctly
3. Use real database (test instance) — mock only external third-party services
4. Include setup/teardown: seed test data in beforeEach, clean in afterEach
5. Test both success AND error paths (400, 401, 403, 404, 500)
6. Use supertest (Node), httpx (Python), or framework-specific test client
