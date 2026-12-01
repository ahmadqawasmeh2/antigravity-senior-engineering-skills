---
name: infrastructure-security-audit
description: Reviews external web and infrastructure security posture across DNS, TLS, HTTP headers, email authentication, exposed services, cloud hosting, and deployment configuration. Use for authorized infrastructure hardening and security assessments beyond application source code.
---

# Infrastructure Security Audit

## Scope first
- Confirm the organization owns or is authorized to assess every domain, IP, hostname, cloud account, and server.
- Define in-scope assets, environment (production/staging), permitted methods, time window, and prohibited actions.
- Default to passive and read-only checks. Do not run intrusive scans, exploit attempts, password guessing, load tests, or configuration changes without explicit written approval.
- Never request passwords, private keys, API secrets, recovery codes, or full credential files. Use approved secret managers and least-privilege read-only identities.

## Assessment areas

### DNS and domain hygiene
- Review authoritative nameservers, A/AAAA/CNAME/MX/TXT/NS/CAA records, stale records, dangling aliases, and unexpected subdomains.
- Verify DNSSEC and registrar DS consistency.
- Check SPF, DKIM, and DMARC presence and alignment. Identify permissive SPF policies, missing DKIM selectors, and DMARC policies that provide monitoring only; do not change mail records automatically.
- Review certificate transparency and known hostname inventory only within the authorized domain scope.

### TLS and HTTPS
- Check certificate validity, chain, hostname coverage, expiry, supported protocol versions, and weak cipher exposure using non-invasive tools.
- Prefer TLS 1.2+ (and TLS 1.3 where supported); identify obsolete SSL/TLS protocols.
- Verify HTTP-to-HTTPS redirects, HSTS suitability, mixed-content exposure, and secure cookie attributes.
- For reverse proxies/CDNs, separately verify edge-to-client and proxy-to-origin encryption.

### HTTP security posture
- Inspect Content-Security-Policy, Strict-Transport-Security, X-Content-Type-Options, Referrer-Policy, and frame protections (CSP `frame-ancestors` or X-Frame-Options).
- Review CORS origins, credentials behavior, methods, and preflight responses. Avoid recommending wildcard origins with credentials.
- Check cache-control on authenticated or sensitive responses, server/version disclosure, directory listing, default pages, and verbose error responses.
- Confirm security headers do not break required application behavior; propose report-only CSP before enforcement when appropriate.

### Network and host exposure
- Inventory only approved public IPs and services. Use conservative, rate-limited discovery; avoid broad or aggressive scanning by default.
- Identify unnecessary public management ports, database ports, remote administration services, and debug endpoints.
- Check firewall/security-group intent against the approved architecture. Prefer private networking, VPN/Zero Trust access, source restrictions, and just-in-time administration.
- Review SSH/RDP exposure, MFA, key-based access, patch posture, endpoint protection, logging, and backup isolation where evidence is available.
- Do not infer that a port is vulnerable solely because it is open; validate service identity and exposure context.

### Cloud and hosting configuration
- Review IAM least privilege, MFA, service identities, access-key rotation, public storage exposure, network ingress/egress, audit logging, encryption, backups, and resource inventory.
- For AWS/Azure/GCP, use provider-native read-only security/audit roles and official posture tools when available. Do not assume permissions or resource types that have not been verified.
- Review hosting control-panel access, deployment secrets, environment separation, CI/CD permissions, artifact integrity, and backup/restore procedures.
- Keep provider-specific findings separate from generic observations and cite the exact resource/configuration evidence.

### Application and server boundary
- Review reverse-proxy trust configuration, forwarded headers, origin access restrictions, request-size/time limits, upload handling, and rate limits.
- Verify that origin servers cannot be reached through unintended direct paths when a CDN/WAF is expected to be mandatory.
- Check that logs redact secrets and personal data, and that security events are retained and monitored.

## Evidence and output
Produce a prioritized report with:
1. Scope and limitations.
2. Executive summary and risk distribution.
3. Findings with severity, affected asset, evidence, impact, remediation, and validation.
4. Quick wins versus architectural work.
5. Items requiring owner confirmation or authenticated access.

Never fabricate scan results, claim compliance certification, or label an asset safe because a scanner found no issue. Distinguish `Not tested`, `Not applicable`, `No finding observed`, and `Confirmed issue`.

## Production safety
- Start with passive checks and documented configuration exports.
- Ask before any active scan beyond low-impact verification.
- Obtain explicit approval before changing firewall rules, DNS, TLS, IAM, server configuration, or production application settings.
- Preserve rollback information and maintenance windows for approved changes.
