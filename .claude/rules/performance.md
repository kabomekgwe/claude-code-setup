---
paths:
  - "src/api/**"
  - "src/services/**"
---

# Performance Rules

- Add Cache-Control headers to GET endpoints
- Use database connection pooling
- Avoid N+1 queries — use eager loading or DataLoader
- Paginate all list endpoints (max 100 items per page)
- Set query timeouts (30s user-facing, 5m background)
- Use streaming for large responses
- Profile before optimizing — measure first
- Index columns used in WHERE, JOIN, ORDER BY
