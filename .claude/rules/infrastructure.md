---
paths:
  - "infrastructure/**"
  - "terraform/**"
  - "k8s/**"
  - "docker/**"
  - "**/Dockerfile*"
  - "**/*.tf"
  - "**/docker-compose*"
---

# Infrastructure Rules

- Multi-stage Docker builds (builder → runner)
- Pin all dependency versions (never :latest in production)
- Run as non-root user in containers
- Use .dockerignore to minimize build context
- Set resource limits in Kubernetes (CPU, memory)
- Tag all resources: team, environment, cost-center
- Enable encryption at rest for all data stores
- Least privilege IAM policies
- All infrastructure as code — no manual changes
- Include HEALTHCHECK in Dockerfiles
- Automated backups with tested restore procedures
