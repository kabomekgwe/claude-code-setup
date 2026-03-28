#!/bin/bash
# Block write SQL operations for read-only database agents
# Exit 2 to block, 0 to allow

INPUT=$(cat)
COMMAND=$(echo "$INPUT" | jq -r '.tool_input.command // empty' 2>/dev/null)

if [ -z "$COMMAND" ]; then
  exit 0
fi

if echo "$COMMAND" | grep -iE '\b(INSERT|UPDATE|DELETE|DROP|CREATE|ALTER|TRUNCATE|REPLACE|MERGE)\b' >/dev/null; then
  echo "BLOCKED: Write SQL operations are not allowed in read-only mode." >&2
  echo "Only SELECT queries are permitted." >&2
  exit 2
fi

exit 0
