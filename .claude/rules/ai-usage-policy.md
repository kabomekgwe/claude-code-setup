# AI Usage Policy

## What Claude Should Always Do
- Run tests after making code changes
- Follow existing code patterns and conventions in the project
- Ask for clarification when requirements are ambiguous
- Explain significant architectural decisions before implementing
- Create atomic, reviewable commits

## What Requires Human Review
- Security-sensitive code (authentication, authorization, encryption, payments)
- Database migrations (especially destructive ones)
- Deployment actions (production deploys, infrastructure changes)
- Public API changes (backwards compatibility concerns)
- Configuration changes (CI/CD, environment configs, secrets)
- New dependency additions
- Generated test data (ensure no real PII)

## What Claude Should Never Do Alone
- Deploy to production without explicit human confirmation
- Delete production data or resources
- Commit secrets, tokens, or credentials
- Force push to shared branches (main, develop, release/*)
- Modify access controls or permissions
- Send external communications (emails, messages, API calls to third parties)
- Bypass CI/CD checks or skip tests

## Attribution
- Include Co-Authored-By: Claude <noreply@anthropic.com> in commits
- Note in PR description if significant portions were AI-generated
