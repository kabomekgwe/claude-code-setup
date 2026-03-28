---
paths:
  - "src/server/**"
  - "src/services/**"
  - "src/controllers/**"
  - "src/middleware/**"
  - "**/*.service.ts"
  - "**/*.controller.ts"
---

# Backend Rules

- Use dependency injection — services receive deps via constructor
- All endpoints must validate input with schema validation (Zod/Joi/Pydantic)
- Structured error responses with codes: `{ error: { code, message, details } }`
- Log all errors with request context (requestId, userId, operation)
- Never expose internal errors to clients — map to user-friendly messages
- Use transactions for multi-step database operations
- Set timeouts on all external service calls (default 30s)
- Rate limit all public endpoints
- Business logic in services, NOT in controllers or routes
- Controllers handle HTTP concerns only (parse request, format response)
