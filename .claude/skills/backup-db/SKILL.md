---
name: backup-db
description: Create a database backup
argument-hint: "[output-path]"
disable-model-invocation: true
user-invocable: true
---

# Database Backup

1. **Detect database** from config/env:
   - PostgreSQL: `pg_dump "$DATABASE_URL" | gzip > backup.sql.gz`
   - MySQL: `mysqldump -u root dbname | gzip > backup.sql.gz`
   - SQLite/D1: `cp database.db backup.db`
2. **Save to** $ARGUMENTS path or default `./backups/{date}-backup.sql.gz`
3. **Verify backup**:
   - File size > 0 bytes
   - Can list tables from backup: `pg_restore --list backup.sql.gz`
4. **Report**: backup size, location, timestamp, database name
5. **Warn** if backup is suspiciously small (< 1KB for non-empty DB)
