---
paths:
  - ".github/**"
  - ".gitlab-ci*"
  - "Jenkinsfile*"
  - "**/*.pipeline.*"
---

# CI/CD Rules

- Pin action versions to SHA (not tags)
- Cache dependencies between runs
- Run tests in parallel when possible
- Fail fast on lint errors (run lint before tests)
- Matrix builds for cross-platform/version testing
- Set timeout on all jobs (prevent hangs)
- Never hardcode secrets — use encrypted repository secrets
- Add status checks as required branch protection
