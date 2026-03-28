---
name: rollback
description: Rollback a deployment to the previous version
argument-hint: "[environment]"
disable-model-invocation: true
user-invocable: true
---
Identify current and previous deployment versions. Confirm rollback with user. Execute rollback (k8s rollout undo, re-deploy previous tag, or git checkout). Verify health. Report status.
