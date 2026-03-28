---
name: changelog
description: Generate a changelog from recent commits
argument-hint: "[since-tag]"
disable-model-invocation: true
user-invocable: true
---
Parse conventional commits since $ARGUMENTS or last tag. Group by: Added (feat), Changed (refactor), Deprecated, Removed, Fixed (fix), Security. Highlight breaking changes. Keep a Changelog format with date.
