---
name: api-test
description: Generate API contract tests
argument-hint: "<api-spec-or-route-file>"
user-invocable: true
---

# Generate API Contract Tests

1. Read OpenAPI spec or route definitions from $ARGUMENTS
2. For each endpoint, generate tests verifying:
   - **Success**: correct status code (200/201/204) and response schema
   - **Validation**: 400/422 on invalid input (missing fields, wrong types)
   - **Authentication**: 401 without token
   - **Authorization**: 403 without required permissions
   - **Not Found**: 404 for non-existent resources
   - **Headers**: required response headers present (Content-Type, rate limit)
   - **Rate Limiting**: 429 when limits exceeded (if applicable)
3. Use supertest (Node), httpx (Python), or framework test client
4. Validate response bodies against expected schemas (Zod or JSON Schema)
5. Test pagination: first page, last page, out-of-range page
6. Test filtering and sorting parameters
