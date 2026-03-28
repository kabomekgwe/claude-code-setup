---
paths:
  - "src/db/**"
  - "src/models/**"
  - "src/repositories/**"
  - "**/migrations/**"
  - "**/*.sql"
  - "prisma/**"
  - "drizzle/**"
---

# Database Rules

- Parameterized queries ONLY — never string concatenation for SQL
- Every migration must be reversible (include up AND down)
- Index all foreign key columns
- Use soft deletes (deleted_at timestamp) for user-facing data
- Include created_at and updated_at on all tables
- Avoid SELECT * — specify columns explicitly
- Use connection pooling with proper limits
- Set query timeouts (30s user-facing, 5m background)
- Name constraints explicitly: fk_orders_user_id, idx_users_email
- CREATE INDEX CONCURRENTLY for tables >1M rows
- Add column → populate → add constraint (never all at once)
