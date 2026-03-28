#!/bin/bash
# Validate conventional commit message format
# Exit 2 to block invalid commits, 0 to allow

INPUT=$(cat)
COMMAND=$(echo "$INPUT" | jq -r '.tool_input.command // empty' 2>/dev/null)

if [ -z "$COMMAND" ]; then
  exit 0
fi

if ! echo "$COMMAND" | grep -qE '^\s*git\s+commit\b'; then
  exit 0
fi

MSG=$(echo "$COMMAND" | sed -n 's/.*-m\s*["'"'"']\([^"'"'"']*\)["'"'"'].*/\1/p')

if [ -z "$MSG" ]; then
  exit 0
fi

PATTERN="^(feat|fix|docs|chore|refactor|test|perf|ci|build|style|revert)(\([a-zA-Z0-9_-]+\))?(!)?: .{1,72}$"
FIRST_LINE=$(echo "$MSG" | head -n1)

if ! echo "$FIRST_LINE" | grep -qE "$PATTERN"; then
  echo "BLOCKED: Commit message does not follow conventional commits format." >&2
  echo "" >&2
  echo "Expected: type(scope): description" >&2
  echo "Types: feat, fix, docs, chore, refactor, test, perf, ci, build, style, revert" >&2
  echo "Example: feat(auth): add OAuth2 login with Google" >&2
  echo "" >&2
  echo "Your message: $FIRST_LINE" >&2
  exit 2
fi

exit 0
