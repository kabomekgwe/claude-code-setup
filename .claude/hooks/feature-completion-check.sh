#!/bin/bash
# Feature Completion Check — runs when Claude finishes a task
# Checks that E2E tests exist for changed features and CHANGELOG is updated

ISSUES=""

# Check if source files were changed (not just config/docs)
CHANGED_SRC=$(git diff --name-only HEAD~1 2>/dev/null | grep -E '\.(ts|tsx|js|jsx|svelte|vue|py|go)$' | grep -v '\.test\.\|\.spec\.\|__tests__' | head -20)

if [ -z "$CHANGED_SRC" ]; then
  # No source changes, skip checks
  exit 0
fi

# Check 1: CHANGELOG.md updated?
CHANGELOG_CHANGED=$(git diff --name-only HEAD~1 2>/dev/null | grep -i 'CHANGELOG.md')
if [ -z "$CHANGELOG_CHANGED" ]; then
  ISSUES="${ISSUES}\n⚠️  CHANGELOG.md not updated. Every feature/fix needs a changelog entry."
fi

# Check 2: E2E tests exist for changed areas?
# Look for test files matching changed source files
HAS_NEW_E2E=false
for f in $(git diff --name-only HEAD~1 2>/dev/null | grep -E '\.e2e\.\|\.spec\.\|playwright\|cypress' | head -5); do
  HAS_NEW_E2E=true
  break
done

# Check if any page/route/component files changed (user-facing)
USER_FACING=$(echo "$CHANGED_SRC" | grep -E 'page\.|route\.|Page\.|Screen\.|components/' | head -5)
if [ -n "$USER_FACING" ] && [ "$HAS_NEW_E2E" = false ]; then
  ISSUES="${ISSUES}\n⚠️  User-facing code changed but no E2E tests found. E2E tests are required for all features."
  ISSUES="${ISSUES}\n   Changed files:"
  for f in $USER_FACING; do
    ISSUES="${ISSUES}\n   - $f"
  done
fi

# Check 3: Unit tests for new source files?
for f in $CHANGED_SRC; do
  basename=$(echo "$f" | sed 's/\.[^.]*$//')
  test_file="${basename}.test.*"
  spec_file="${basename}.spec.*"
  if ! find . -path "./$test_file" -o -path "./$spec_file" 2>/dev/null | grep -q .; then
    # Only warn for new files (not modifications)
    if git diff --name-status HEAD~1 2>/dev/null | grep "^A.*$f" >/dev/null 2>&1; then
      ISSUES="${ISSUES}\n⚠️  New file $f has no corresponding test file."
    fi
  fi
done

if [ -n "$ISSUES" ]; then
  echo ""
  echo "━━━ Feature Completion Check ━━━"
  echo -e "$ISSUES"
  echo ""
  echo "Run /feature-done to see the full checklist."
  echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
fi

exit 0
