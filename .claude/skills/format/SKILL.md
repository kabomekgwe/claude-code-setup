---
name: format
description: Format code files according to project standards
argument-hint: "[file or directory]"
disable-model-invocation: true
user-invocable: true
---

# Format Code

1. **Detect formatter** from config:
   - `.prettierrc*` or `prettier` in package.json → `npx prettier --write`
   - `[tool.black]` in pyproject.toml → `python -m black`
   - `[tool.ruff.format]` → `python -m ruff format`
   - Go files → `gofmt -w`
   - Rust files → `rustfmt`
2. **Run on target**: $ARGUMENTS or entire project
3. **Show diff** of changes made (use `--check` first to preview)
4. **Apply changes** after confirmation
5. Report: X files formatted, Y files unchanged
