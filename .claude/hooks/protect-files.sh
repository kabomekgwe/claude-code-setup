#!/bin/bash
# Protect critical files from deletion
# Exit 2 to block, 0 to allow

INPUT=$(cat)
COMMAND=$(echo "$INPUT" | jq -r '.tool_input.command // empty' 2>/dev/null)

if [ -z "$COMMAND" ]; then
  exit 0
fi

PROTECTED_PATTERNS=(
  ".env"
  ".env."
  "package-lock.json"
  "yarn.lock"
  "pnpm-lock.yaml"
  "bun.lockb"
  ".git/"
  "node_modules"
  "CLAUDE.md"
  ".claude/settings.json"
)

if echo "$COMMAND" | grep -qE '^\s*rm\b'; then
  for pattern in "${PROTECTED_PATTERNS[@]}"; do
    if echo "$COMMAND" | grep -q "$pattern"; then
      echo "BLOCKED: Cannot delete protected file/directory matching '$pattern'" >&2
      echo "Protected files: .env*, lockfiles, .git/, node_modules/, CLAUDE.md, .claude/settings.json" >&2
      exit 2
    fi
  done
fi

exit 0
