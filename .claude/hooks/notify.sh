#!/bin/bash
# Send desktop notification when Claude finishes a task

TITLE="Claude Code"
MESSAGE="Task completed"

if command -v osascript &>/dev/null; then
  osascript -e "display notification \"$MESSAGE\" with title \"$TITLE\"" 2>/dev/null
elif command -v notify-send &>/dev/null; then
  notify-send "$TITLE" "$MESSAGE" 2>/dev/null
fi

exit 0
