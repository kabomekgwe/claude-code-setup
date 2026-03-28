---
name: release
description: Create a new release with version bump and changelog
argument-hint: "[major|minor|patch]"
disable-model-invocation: true
user-invocable: true
---
1. Determine version from conventional commits (breaking->major, feat->minor, fix->patch) or $ARGUMENTS
2. Update version files (package.json, pyproject.toml, etc.)
3. Generate changelog from commits since last tag
4. Create commit: chore(release): vX.Y.Z
5. Create git tag: vX.Y.Z
6. Push commit and tag
7. Create GitHub release: gh release create
