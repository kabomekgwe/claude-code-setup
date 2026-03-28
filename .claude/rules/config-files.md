---
paths:
  - "*.config.*"
  - ".eslintrc*"
  - ".prettierrc*"
  - "tsconfig*"
  - "package.json"
  - "pyproject.toml"
---

# Config File Rules

- Comment non-obvious configuration decisions
- Keep configs minimal — only override defaults when needed
- Extend from shared base configs when available
- Document why settings differ from defaults
- Use exact versions in package.json (or rely on lockfile)
- Keep devDependencies separate from dependencies
- Review config changes carefully in PRs
