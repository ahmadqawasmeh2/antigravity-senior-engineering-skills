---
name: security-audit
description: Audits application code and configuration for common security weaknesses and recommends prioritized mitigations. Use for security reviews, authentication/authorization, file uploads, APIs, secrets, and production hardening.
---

# Application Security Audit

Use a risk-based approach. Verify the actual implementation and threat model.

## Core checks
- Authentication: password handling, MFA where required, session lifecycle, token expiry/revocation, secure cookies.
- Authorization: object-level access, role/permission checks, tenant isolation, privilege escalation.
- Input/output: validation, context-aware output encoding, SQL parameterization, safe template rendering.
- Web risks: CSRF, XSS, SSRF, open redirects, path traversal, request smuggling exposure at infrastructure boundaries.
- Uploads: size/type/content validation, randomized storage names, non-executable storage, malware scanning where required.
- Secrets: environment/config management, key rotation, no secrets in source, logs, error pages, or client bundles.
- APIs: rate limits, pagination caps, CORS, webhook signature/replay protection, safe error messages.
- Dependencies: known vulnerabilities and supported versions; do not update packages without authorization.
- Operations: TLS, least privilege, backups, audit logs, patching, monitoring, secure headers.

## Audit process
1. Identify assets, actors, trust boundaries, and sensitive data.
2. Trace untrusted input to sensitive operations.
3. Verify authorization at the resource level, not only route level.
4. Reproduce findings safely without accessing or modifying real user data.
5. Prioritize by exploitability and impact.
6. Recommend minimal fixes and regression tests.

## Rules
- Never exploit live systems, exfiltrate data, or perform destructive testing without explicit authorization and scope.
- Do not disable TLS verification, authentication, or security middleware as a fix.
- Do not claim compliance or security certification based on a code scan.
- Redact secrets and personal information in all outputs.
