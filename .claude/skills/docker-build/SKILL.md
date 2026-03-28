---
name: docker-build
description: Build Docker images with proper tagging
argument-hint: "[tag]"
disable-model-invocation: true
user-invocable: true
---
Build multi-stage Dockerfile. Tag with: git SHA, version, latest. Report image size. Suggest optimizations if >500MB (smaller base, fewer layers, .dockerignore).
