#!/bin/bash
# Run linter on files after they are edited

INPUT=$(cat)
FILE_PATH=$(echo "$INPUT" | jq -r '.tool_input.file_path // empty' 2>/dev/null)

if [ -z "$FILE_PATH" ]; then
  exit 0
fi

case "$FILE_PATH" in
  *.md|*.txt|*.json|*.yaml|*.yml|*.toml|*.lock|*.svg|*.png|*.jpg)
    exit 0
    ;;
esac

EXT="${FILE_PATH##*.}"

case "$EXT" in
  ts|tsx|js|jsx)
    if command -v npx &>/dev/null; then
      RESULT=$(npx eslint "$FILE_PATH" --format compact 2>/dev/null)
      if [ $? -ne 0 ] && [ -n "$RESULT" ]; then
        echo "Lint issues in $FILE_PATH:"
        echo "$RESULT"
      fi
    fi
    ;;
  py)
    if command -v python3 &>/dev/null; then
      RESULT=$(python3 -m ruff check "$FILE_PATH" 2>/dev/null)
      if [ $? -ne 0 ] && [ -n "$RESULT" ]; then
        echo "Lint issues in $FILE_PATH:"
        echo "$RESULT"
      fi
    fi
    ;;
esac

exit 0
