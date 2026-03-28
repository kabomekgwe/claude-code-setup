---
name: dependency-check
description: Check for outdated dependencies and suggest updates
disable-model-invocation: true
user-invocable: true
---
Run npm outdated / pip list --outdated. Categorize: patch (safe), minor (review changelog), major (breaking changes possible). Suggest update strategy starting with security patches.
