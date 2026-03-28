---
paths:
  - "src/auth/**"
  - "src/security/**"
  - "**/middleware/auth*"
  - "**/middleware/csrf*"
  - "**/middleware/rate*"
---

# Security Rules

- Never log tokens, credentials, or passwords
- Use bcrypt (min 12 rounds) for password hashing
- Rate limit auth endpoints (max 5 attempts/minute)
- Set secure cookie flags: HttpOnly, Secure, SameSite=Strict
- Validate JWT signature AND expiration AND issuer
- Use CSRF tokens for all state-changing requests
- Implement account lockout after repeated failures
- Use constant-time comparison for token validation
- Rotate secrets on a schedule
- Never expose internal error details to API consumers
