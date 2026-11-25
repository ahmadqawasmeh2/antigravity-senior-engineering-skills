---
name: devops-deployment
description: Plans and executes safe build, release, deployment, configuration, and infrastructure workflows. Use for CI/CD, Windows or Linux servers, IIS, Apache, Nginx, Docker, environment variables, and rollback.
---

# DevOps and Deployment

## Inspect environment
- Identify OS, web server, runtime, process manager, deployment topology, network boundaries, filesystem permissions, service accounts, and deployment method.
- Read actual build scripts, CI config, Dockerfiles, server config, and environment variable names.
- Never assume Linux commands on Windows or vice versa.

## Release planning
- Define artifact, configuration, secrets, database changes, maintenance window, health checks, and rollback.
- Verify compatibility between old and new application versions during rolling or staged deployment.
- Build reproducibly; pin dependencies through lockfiles.
- Separate secrets from artifacts and source control.
- Apply least privilege to service identities and filesystem permissions.

## Safety
- Do not deploy, restart production services, change DNS/firewall rules, rotate credentials, or modify production configuration without explicit authorization.
- Before changes, capture current state and a rollback path.
- Avoid exposing environment files, private keys, connection strings, and tokens.
- Do not run broad permission changes such as granting full control to everyone.

## Verification
Check build result, service health, logs, TLS, routes, static assets, database connectivity, queue workers, scheduled tasks, and key user journeys. Confirm rollback readiness. Report exactly what was changed and verified.
