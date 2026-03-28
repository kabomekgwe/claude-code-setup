#!/bin/bash
# Check test coverage meets thresholds

THRESHOLD_LINE=80
THRESHOLD_BRANCH=70

if [ -f "package.json" ]; then
  if grep -q '"vitest"' package.json 2>/dev/null; then
    RESULT=$(npx vitest run --coverage --silent 2>&1)
  elif grep -q '"jest"' package.json 2>/dev/null; then
    RESULT=$(npx jest --coverage --silent 2>&1)
  fi
fi

if [ -z "$RESULT" ]; then
  echo "Coverage tool not detected. Skipping coverage check."
  exit 0
fi

LINE_COV=$(echo "$RESULT" | grep -oE 'Lines\s*:\s*[0-9.]+' | grep -oE '[0-9.]+' | head -1)
BRANCH_COV=$(echo "$RESULT" | grep -oE 'Branches\s*:\s*[0-9.]+' | grep -oE '[0-9.]+' | head -1)

ISSUES=""

if [ -n "$LINE_COV" ]; then
  if (( $(echo "$LINE_COV < $THRESHOLD_LINE" | bc -l 2>/dev/null) )); then
    ISSUES="${ISSUES}\n- Line coverage ${LINE_COV}% is below threshold of ${THRESHOLD_LINE}%"
  fi
fi

if [ -n "$BRANCH_COV" ]; then
  if (( $(echo "$BRANCH_COV < $THRESHOLD_BRANCH" | bc -l 2>/dev/null) )); then
    ISSUES="${ISSUES}\n- Branch coverage ${BRANCH_COV}% is below threshold of ${THRESHOLD_BRANCH}%"
  fi
fi

if [ -n "$ISSUES" ]; then
  echo "Coverage below thresholds:"
  echo -e "$ISSUES"
fi

exit 0
