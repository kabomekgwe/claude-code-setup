---
name: type-check
description: Run TypeScript or mypy type checking
disable-model-invocation: true
user-invocable: true
---

# Type Check

1. **Detect type checker**:
   - `tsconfig.json` → `npx tsc --noEmit`
   - `pyproject.toml` with mypy → `python -m mypy .`
   - `pyproject.toml` with pyright → `npx pyright`
   - `svelte.config.*` → `npx svelte-check`
2. **Run** and capture all output
3. **Report errors** with:
   - File and line number
   - Error code and description
   - The offending code snippet
   - Suggested fix for each error (common patterns)
4. Group by file, sort by severity
5. Report total: X errors in Y files
