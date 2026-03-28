---
name: migrate-db
description: Create or run database migrations
argument-hint: "<description or 'run'>"
disable-model-invocation: true
user-invocable: true
---
If $ARGUMENTS is 'run': execute pending migrations, verify schema state.
Otherwise: create new migration with up/down functions. Safe patterns: add column->populate->constrain. CREATE INDEX CONCURRENTLY for large tables. Validate SQL safety.
