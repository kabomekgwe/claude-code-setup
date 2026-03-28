---
name: lint
description: Run linting on the project or specific files
argument-hint: "[file or directory]"
disable-model-invocation: true
user-invocable: true
---

# Run Linter

1. **Detect linter** from config:
   - `.eslintrc*` or `eslint.config.*` → `npx eslint`
   - `ruff.toml` or `[tool.ruff]` → `python -m ruff check`
   - `.pylintrc` → `python -m pylint`
   - `.golangci.yml` → `golangci-lint run`
2. **Run on target**:
   - If $ARGUMENTS provided: lint those files/directories
   - Otherwise: lint entire project
3. **Report issues** grouped by severity (error/warning/info)
4. **Show fix count**: how many are auto-fixable
5. **Offer auto-fix**: run with `--fix` flag if user confirms
6. Report total: X errors, Y warnings across Z files
