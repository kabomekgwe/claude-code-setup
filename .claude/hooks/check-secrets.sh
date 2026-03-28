#!/bin/bash
# Scan staged/unstaged changes for accidentally committed secrets

ISSUES=""

check_for_secrets() {
  local DIFF="$1"
  local SOURCE="$2"

  if echo "$DIFF" | grep -qE 'AKIA[0-9A-Z]{16}'; then
    ISSUES="${ISSUES}\n- Possible AWS Access Key found in $SOURCE"
  fi

  if echo "$DIFF" | grep -qiE '(api[_-]?key|api[_-]?secret|api[_-]?token)\s*[=:]\s*["\x27]?[A-Za-z0-9/+=]{20,}'; then
    ISSUES="${ISSUES}\n- Possible API key/token found in $SOURCE"
  fi

  if echo "$DIFF" | grep -q 'BEGIN.*PRIVATE KEY'; then
    ISSUES="${ISSUES}\n- Private key found in $SOURCE"
  fi

  if echo "$DIFF" | grep -qiE '(postgres|mysql|mongodb|redis)://[^:]+:[^@]+@'; then
    ISSUES="${ISSUES}\n- Database connection string with password found in $SOURCE"
  fi

  if echo "$DIFF" | grep -qE '(ghp|gho|ghu|ghs|ghr)_[A-Za-z0-9_]{36,}'; then
    ISSUES="${ISSUES}\n- Possible GitHub token found in $SOURCE"
  fi

  if echo "$DIFF" | grep -qiE '(password|passwd|secret)\s*[=:]\s*["\x27][^\s]{8,}'; then
    ISSUES="${ISSUES}\n- Possible hardcoded password/secret found in $SOURCE"
  fi
}

STAGED=$(git diff --cached 2>/dev/null)
if [ -n "$STAGED" ]; then
  check_for_secrets "$STAGED" "staged changes"
fi

UNSTAGED=$(git diff 2>/dev/null)
if [ -n "$UNSTAGED" ]; then
  check_for_secrets "$UNSTAGED" "unstaged changes"
fi

if [ -n "$ISSUES" ]; then
  echo "WARNING: Potential secrets detected in your changes:"
  echo -e "$ISSUES"
  echo ""
  echo "Please review and remove any real secrets before committing."
fi

exit 0
