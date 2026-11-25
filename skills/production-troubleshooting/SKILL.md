---
name: production-troubleshooting
description: Safely investigates live production incidents involving availability, IIS or web servers, PHP workers, queues, databases, DNS, TLS, storage, and network connectivity. Use when a deployed system is failing or degraded.
---

# Production Troubleshooting

Production is a high-risk environment. Start read-only and preserve evidence.

## Triage
- Establish impact, start time, affected systems/users, recent changes, severity, and current workaround.
- Map request path: DNS → network/firewall → load balancer/proxy → IIS/Apache/Nginx → runtime/PHP → application → cache/queue/database/external dependency.
- Check health endpoints, service state, event/system logs, application logs, web-server logs, PHP logs, database health, queue depth, disk space, and certificate status.
- Correlate timestamps and request IDs. Account for timezone differences.

## Windows/IIS/PHP specifics
- Verify site bindings, app pool identity/state, physical path, virtual directories, handler mappings, FastCGI configuration, ACLs, and application pool recycling.
- Distinguish HTTP 404 routing/path issues from 401/403 identity/authorization issues and 500 runtime/application errors.
- Verify PHP executable path, extensions, environment variables, and FastCGI settings.
- Use PowerShell commands appropriate to the installed Windows/IIS modules. Do not assume a command or module exists; check first.

## Network
- Test DNS resolution, TCP reachability, TLS handshake, and HTTP response separately.
- `Test-NetConnection` tests TCP reachability; ICMP ping does not prove an application port is open.
- Confirm source/destination IP, port, protocol, firewall direction, and NAT/proxy path.
- Never open broad inbound access as a diagnostic shortcut.

## Change control
- Read-only diagnostics first.
- Get approval before restart, failover, config edit, firewall/DNS change, cache clear, queue purge, data repair, or deployment.
- Preserve logs and current configuration before modifying anything.
- Avoid repeating actions that can duplicate payments, notifications, or data updates.

## Incident report
Provide impact, timeline, evidence, confirmed cause versus hypotheses, safe remediation options, approval needed, verification, and prevention. Never claim a fix without post-change verification.
