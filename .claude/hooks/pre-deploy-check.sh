#!/bin/bash
# Verify project is deployment-ready
# Exit 2 to block deploy, 0 to allow

ERRORS=""

if [ -n "$(git status --porcelain 2>/dev/null)" ]; then
  ERRORS="${ERRORS}\n- Uncommitted changes detected. Commit or stash before deploying."
fi

BRANCH=$(git branch --show-current 2>/dev/null)
if [ "$BRANCH" != "main" ] && [ "$BRANCH" != "master" ] && [[ "$BRANCH" != release/* ]]; then
  ERRORS="${ERRORS}\n- WARNING: Deploying from branch '$BRANCH' (expected main/master/release/*)"
fi

if [ -f "package.json" ]; then
  npm test --silent 2>/dev/null
  if [ $? -ne 0 ]; then
    ERRORS="${ERRORS}\n- Tests are failing. Fix tests before deploying."
  fi
fi

if [ -f "package.json" ] && grep -q '"build"' package.json; then
  npm run build --silent 2>/dev/null
  if [ $? -ne 0 ]; then
    ERRORS="${ERRORS}\n- Build is failing. Fix build before deploying."
  fi
fi

if [ -n "$ERRORS" ]; then
  echo "DEPLOYMENT BLOCKED: Pre-deploy checks failed:" >&2
  echo -e "$ERRORS" >&2
  exit 2
fi

echo "All pre-deploy checks passed."
exit 0
