---
name: version-bump
description: Bump the project version number
argument-hint: "<major|minor|patch>"
disable-model-invocation: true
user-invocable: true
---
Accept bump type from $ARGUMENTS. Read current version. Calculate new version (semver). Update all version references. Create commit: chore: bump version to X.Y.Z.
