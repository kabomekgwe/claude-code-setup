---
paths:
  - "src/api/**"
  - "src/routes/**"
  - "**/api/**"
---

# API Design Rules

- Version all endpoints: `/api/v1/`
- Use plural nouns for resources: `/users`, `/orders`
- Proper HTTP methods: GET=read, POST=create, PUT=replace, PATCH=update, DELETE=remove
- Consistent response: `{ data, meta, errors }`
- Pagination: `?page=1&limit=20` with `meta: { total, page, limit, pages }`
- Rate limiting headers: X-RateLimit-Limit, X-RateLimit-Remaining
- Error format RFC 7807: `{ type, title, status, detail }`
- Never remove fields from responses — deprecate first
- New required request fields must have defaults
- Cache-Control headers on GET endpoints
