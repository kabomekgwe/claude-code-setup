---
name: security-scan
description: Run a comprehensive security scan on the codebase
disable-model-invocation: true
user-invocable: true
context: fork
agent: security-auditor
---
Check: hardcoded secrets, SQL injection vectors, XSS vulnerabilities, insecure dependencies (npm audit/pip-audit), missing security headers, insecure cookies, exposed debug endpoints, open CORS. Report with CVSS severity.
