---
name: k8s-deploy
description: Deploy to Kubernetes cluster
argument-hint: "<namespace>"
disable-model-invocation: true
user-invocable: true
---
Validate manifests (kubectl --dry-run=client). Apply to $ARGUMENTS namespace. Monitor rollout status (timeout 300s). Verify pod health. Check logs for errors. Report status.
