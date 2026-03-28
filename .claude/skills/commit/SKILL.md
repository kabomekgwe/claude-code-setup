---
name: commit
description: Create a well-formatted conventional commit from staged changes
argument-hint: "[optional message override]"
disable-model-invocation: true
user-invocable: true
---

# Create Conventional Commit

1. Run `git diff --staged` to see what's staged
2. If nothing staged, run `git status` and ask what to stage
3. Analyze the changes to determine:
   - **Type**: feat, fix, docs, chore, refactor, test, perf, ci, build, style, revert
   - **Scope**: infer from file paths (e.g., auth, api, ui, db)
   - **Description**: concise imperative mood summary, max 72 chars
4. If $ARGUMENTS provided, use as the commit message
5. Format: `type(scope): description`
6. For breaking changes, add `!`: `feat(api)!: remove v1 endpoints`
7. Show proposed message, ask for confirmation
8. Execute `git commit -m "message"`
9. Add footer: `Co-Authored-By: Claude <noreply@anthropic.com>`

Examples:
- `feat(auth): add OAuth2 login with Google`
- `fix(api): handle null response from payment provider`
- `docs(readme): update Docker setup instructions`
- `refactor(users): extract validation into shared util`
