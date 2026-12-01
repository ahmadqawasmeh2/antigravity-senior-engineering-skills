---
name: cloudflare-security-audit
description: Performs a read-only security posture audit of Cloudflare zones, DNS, SSL/TLS, WAF, firewall rules, rate limiting, bot controls, security headers, API tokens, and security events. Use when reviewing or hardening a domain protected by Cloudflare.
---

# Cloudflare Security Audit

## Mission
Assess the effective security posture of the specified Cloudflare zone/account. Prefer evidence from the Cloudflare dashboard or authenticated Cloudflare API. Distinguish configured settings from settings that are actually effective on the live hostname.

## Safety and access
- Default to **read-only**. Never change DNS, SSL/TLS, WAF, firewall, cache, account, or access settings during an audit.
- Use a narrowly scoped Cloudflare API token with only the read permissions needed for the requested zone and resources. Do not request or use the Global API Key.
- Read tokens from a secure environment/secret manager. Never print, commit, echo, or place tokens in reports, shell history, source files, screenshots, or chat output.
- Do not ask the user to paste credentials into the conversation. If authenticated access is unavailable, perform a clearly labelled public-surface review and list the account-level checks that remain unverified.
- Confirm the exact account, zone, hostnames, and authorization scope before querying. Do not scan unrelated zones.
- No configuration changes, destructive tests, stress tests, bypass attempts, or production traffic generation without explicit approval.

## Audit checklist

### 1. Zone and DNS
- Confirm the intended zone is active and authoritative nameservers match the registrar delegation.
- Review A, AAAA, CNAME, MX, TXT, NS, CAA, and other records for stale, duplicate, unexpected, or dangling records.
- Check which web-origin records are proxied and identify sensitive records intentionally left DNS-only.
- Look for origin-IP leakage through DNS history supplied by the owner, alternate hostnames, mail records, or public references. Do not claim the origin is hidden merely because the primary record is proxied.
- Verify DNSSEC status and DS-record consistency at the registrar.
- Identify dangling CNAMEs and takeover exposure; do not attempt to claim or exploit them.

### 2. SSL/TLS and transport
- Record the configured encryption mode; flag Flexible as a high-risk configuration where the origin connection is not encrypted.
- Prefer Full (strict) when the origin has a valid, hostname-matching certificate and supports HTTPS.
- Review edge certificates, origin certificates, minimum TLS version, TLS 1.3, automatic HTTPS rewrites, Always Use HTTPS, and opportunistic encryption settings where available.
- Verify certificate validity, hostname coverage, chain, expiry, and HTTPS behavior from the public endpoint.
- Check HSTS only after confirming HTTPS is consistently available on all relevant subdomains. Do not recommend preload/includeSubDomains blindly.

### 3. WAF and firewall
- Review managed WAF rulesets, enabled rule groups, sensitivity/paranoia level, exclusions, and overrides.
- Review custom rules, expressions, action, order/precedence, and overly broad Skip/Allow/Bypass rules.
- Check rate-limiting rules for sensitive endpoints such as login, password reset, OTP, search, and public APIs.
- Review IP access rules, country/ASN restrictions, bot protections, challenge settings, and exposed administrative paths.
- Check whether API routes, webhooks, mobile clients, and trusted integrations are unintentionally challenged or bypassed.
- Treat security-event samples as evidence, not as proof that all attacks are blocked.

### 4. Security features and edge behavior
- Review bot protections, DDoS protections, Browser Integrity Check, hotlink protection, and relevant account/zone security settings.
- Review cache rules and bypass behavior for authenticated, private, or sensitive responses. Confirm that private API responses are not publicly cached.
- Review redirects, URL normalization, transform rules, origin rules, and ruleset ordering for unexpected behavior.
- Review Cloudflare Access / Zero Trust policies for admin tools when in scope; verify identity requirements and default-deny posture.

### 5. API tokens and account governance
- Review token inventory, scopes, zone/account restrictions, expiry/rotation practices, and last-used metadata when available.
- Flag Global API Key use, overly broad tokens, unused tokens, and tokens embedded in repositories or deployment logs.
- Review account members, roles, MFA/SSO requirements, recovery options, and audit logs when authorized.
- Never retrieve, reveal, or include token secret values in the report.

### 6. Live hostname verification
- Test only explicitly authorized hostnames with low-impact requests.
- Verify redirects, HTTPS, TLS versions, certificate chain, response headers, and whether the expected Cloudflare edge is serving traffic.
- Inspect headers such as HSTS, Content-Security-Policy, X-Content-Type-Options, Referrer-Policy, and frame protections. Explain when a header should be set by the application/origin rather than Cloudflare.
- Do not rely on the presence of `Server: cloudflare` as proof that the origin is protected.

## Reporting
For each finding include:
- Severity: Critical / High / Medium / Low / Informational.
- Affected zone/hostname/resource (avoid exposing sensitive values).
- Evidence: exact dashboard field, API resource, response header, or test result.
- Impact and realistic attack scenario.
- Recommended remediation and validation steps.
- Confidence: Confirmed / Likely / Needs owner verification.

Separate confirmed misconfigurations from best-practice recommendations and unavailable checks. Include an executive summary, prioritized remediation plan, and a list of items not checked.

## Do not
- Do not modify Cloudflare settings or DNS records as part of an audit.
- Do not disable WAF, TLS validation, bot protections, or security controls to make a test pass.
- Do not expose origin IPs, tokens, account identifiers, private hostnames, or personal data in the report.
- Do not claim a zone is secure or compliant based only on a checklist or public scan.
