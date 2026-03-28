---
name: deploy
description: Deploy the application to a specified environment
argument-hint: "<environment>"
disable-model-invocation: true
user-invocable: true
---
1. Pre-checks: clean git status, tests pass, lint clean, build succeeds
2. Confirm target environment from $ARGUMENTS (staging/production)
3. Execute deploy command (detect from package.json/Makefile)
4. Verify health endpoint
5. Report deployment status with version
