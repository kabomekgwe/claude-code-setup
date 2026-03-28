---
name: unit-test
description: Generate unit tests for a file or function
argument-hint: "<file-path>"
user-invocable: true
---

# Generate Unit Tests

1. Read the target file from $ARGUMENTS
2. Identify all public functions, methods, and exports
3. For each function, generate tests covering:
   - **Happy path**: normal inputs → expected outputs
   - **Edge cases**: null, undefined, empty string, empty array, 0, boundary values
   - **Error handling**: invalid inputs → appropriate errors/exceptions
   - **Return types**: verify correct types are returned
4. Use the project's test framework (detect from config)
5. Follow AAA pattern: Arrange → Act → Assert (separate with blank lines)
6. Use descriptive names: `it('should return empty array when no items match filter')`
7. Mock external dependencies (database, APIs, file system)
8. Place test file next to source: `foo.ts` → `foo.test.ts`
9. Import from relative path, not aliases (for test isolation)
