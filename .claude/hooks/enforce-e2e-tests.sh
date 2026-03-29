#!/bin/bash
# Enforce E2E tests when creating PRs
# Blocks `gh pr create` if user-facing changes have no E2E tests

INPUT=$(cat)
COMMAND=$(echo "$INPUT" | jq -r '.tool_input.command // empty' 2>/dev/null)

if [ -z "$COMMAND" ]; then
  exit 0
fi

# Only check on PR creation
if ! echo "$COMMAND" | grep -qE 'gh\s+pr\s+create'; then
  exit 0
fi

# Get changed files vs base branch
BASE=$(git symbolic-ref refs/remotes/origin/HEAD 2>/dev/null | sed 's@^refs/remotes/origin/@@' || echo "main")
CHANGED=$(git diff --name-only "$BASE"...HEAD 2>/dev/null)

# Check for user-facing changes
USER_FACING=$(echo "$CHANGED" | grep -E 'page\.|route\.|Page\.|Screen\.|View\.|components/' | head -5)

if [ -z "$USER_FACING" ]; then
  exit 0  # No user-facing changes, allow PR
fi

# Check for E2E test files in the diff
E2E_TESTS=$(echo "$CHANGED" | grep -E '\.e2e\.\|\.spec\.\|playwright/\|cypress/\|tests/e2e/' | head -5)

if [ -z "$E2E_TESTS" ]; then
  echo "BLOCKED: PR contains user-facing changes but no E2E tests." >&2
  echo "" >&2
  echo "User-facing files changed:" >&2
  echo "$USER_FACING" | while read -r f; do echo "  - $f" >&2; done
  echo "" >&2
  echo "You MUST add E2E tests before creating a PR." >&2
  echo "Run /e2e-test to generate them." >&2
  exit 2
fi

# Check CHANGELOG
CHANGELOG=$(echo "$CHANGED" | grep -i 'CHANGELOG.md')
if [ -z "$CHANGELOG" ]; then
  echo "WARNING: CHANGELOG.md not updated. Add a changelog entry before merging." >&2
  # Don't block, just warn
fi

exit 0
