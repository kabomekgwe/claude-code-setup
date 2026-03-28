---
name: seed-db
description: Seed the database with development or test data
disable-model-invocation: true
user-invocable: true
---

# Seed Database

1. **Detect seed framework** from project config:
   - Drizzle: look for seed script in package.json or `src/db/seed.ts`
   - Prisma: `npx prisma db seed`
   - Custom: check for `scripts/seed.*` or `db/seeds/`
2. **Run seeds in dependency order**: parents before children
   - Users before orders, categories before products, etc.
3. **Generate realistic data** if no seed exists:
   - Use faker-like patterns for names, emails, dates
   - Maintain referential integrity between tables
   - Include edge cases (empty arrays, null optional fields)
4. **Verify integrity**: check row counts, foreign key consistency
5. **Report**: rows inserted per table, total time
