<div align="center">

# Antigravity Senior Engineering Skills

**A practical, version-aware skills library for serious software engineering with AI coding agents.**

[![Skills](https://img.shields.io/badge/skills-21-6f42c1?style=for-the-badge)](./skills)
[![Platform](https://img.shields.io/badge/platform-Google%20Antigravity-4285F4?style=for-the-badge)](https://antigravity.google/)
[![License: MIT](https://img.shields.io/badge/license-MIT-2ea44f?style=for-the-badge)](./LICENSE)
[![Validation](https://img.shields.io/badge/validation-automated-success?style=for-the-badge)](.github/workflows/validate-skills.yml)

*Laravel · PHP · MySQL · Oracle · REST APIs · Architecture · Cloudflare · Infrastructure Security · Testing · DevOps*

</div>

---

## Why this library?

AI coding agents can generate code quickly, but reliable engineering requires more than code generation. They need to inspect the real codebase, verify framework and database versions, understand existing behavior, test changes, and respect production safety boundaries.

This repository provides **21 focused Agent Skills** that encode those working practices. Skills are designed for progressive disclosure: the agent can discover a concise description and load the detailed instructions when a task matches.

> These skills improve consistency; they do not guarantee correctness. Always review changes and verify tests before merging or deploying.

## Skill catalog

| Skill | What it helps with |
|---|---|
| [Senior Software Engineering](./skills/senior-software-engineering) | Senior-level technical judgment, ownership, trade-offs, quality, and production-safe delivery |
| [Software Development](./skills/software-development) | End-to-end product development from requirements and design through implementation, testing, and release |
| [Engineering Standards](./skills/engineering-standards) | Disciplined implementation, scope control, verification, and delivery reports |
| [Software Architecture](./skills/software-architecture) | Architecture reviews, boundaries, dependencies, and safe refactoring |
| [Laravel Engineering](./skills/laravel-engineering) | Version-aware Laravel development, Eloquent, queues, scheduling, and migrations |
| [PHP Engineering](./skills/php-engineering) | PHP compatibility, types, Composer, error handling, and secure coding |
| [Database Engineering](./skills/database-engineering) | Relational modeling, SQL, transactions, indexes, and safe migrations |
| [MySQL Optimization](./skills/mysql-optimization) | MySQL/MariaDB query plans, indexes, and large-table performance |
| [Oracle Engineering](./skills/oracle-engineering) | Oracle SQL/PLSQL, OCI8, Laravel integration, and Oracle-specific behavior |
| [API Engineering](./skills/api-engineering) | REST contracts, authorization, validation, webhooks, and integrations |
| [Frontend Engineering](./skills/frontend-engineering) | Responsive, accessible frontends and browser-side debugging |
| [Debugging & Root Cause](./skills/debugging-root-cause) | Evidence-based troubleshooting and root-cause analysis |
| [Code Review](./skills/code-review) | Correctness, regressions, security, performance, and maintainability reviews |
| [Automated Testing](./skills/automated-testing) | Unit, integration, API, database, and browser test strategy |
| [Security Audit](./skills/security-audit) | Application security review and prioritized remediation |
| [Cloudflare Security Audit](./skills/cloudflare-security-audit) | Read-only Cloudflare zone, DNS, TLS, WAF, firewall, rate-limit, and token posture review |
| [Infrastructure Security Audit](./skills/infrastructure-security-audit) | DNS, TLS, HTTP headers, email authentication, exposed services, cloud, and hosting posture review |
| [Performance Optimization](./skills/performance-optimization) | Measurement-led performance diagnosis and tuning |
| [System Design](./skills/system-design) | Scalable system design, reliability, tenancy, and trade-offs |
| [DevOps & Deployment](./skills/devops-deployment) | Release planning, CI/CD, infrastructure, and rollback safety |
| [Production Troubleshooting](./skills/production-troubleshooting) | Safe production diagnosis, Windows/IIS/PHP, networking, and incidents |

## Quick start

### Requirements

- Google Antigravity with Agent Skills support.
- Windows PowerShell 5.1+ or PowerShell 7+ for the installer.
- Git installed on your machine.

### Install globally (all workspaces)

```powershell
git clone https://github.com/ahmadqawasmeh2/antigravity-senior-engineering-skills.git
cd antigravity-senior-engineering-skills
.\scripts\install.ps1 -Scope Global
```

Global destination on Windows:

```text
%USERPROFILE%\.gemini\config\skills\
```

### Install into one project

Run from the cloned library and provide the target project path:

```powershell
.\scripts\install.ps1 -Scope Workspace -WorkspacePath "C:\path\to\your-project"
```

Workspace destination:

```text
<your-project>\.agents\skills\
```

### Update the library

```powershell
cd antigravity-senior-engineering-skills
git pull
.\scripts\install.ps1 -Scope Global -Force
```

`-Force` backs up any existing skill folder before replacing it. Without `-Force`, the installer stops rather than overwriting existing skills.

### Uninstall

```powershell
.\scripts\uninstall.ps1 -Scope Global
```

For workspace installation:

```powershell
.\scripts\uninstall.ps1 -Scope Workspace -WorkspacePath "C:\path\to\your-project"
```

The uninstaller only targets the skill names shipped in this repository. Review the confirmation prompt before proceeding.

## Using the skills

Antigravity can select relevant skills automatically based on their descriptions. You can also invoke a skill explicitly from the agent prompt, for example:

```text
/laravel-engineering
/code-review
/oracle-engineering
/production-troubleshooting
```

After installation, restart Antigravity or refresh its Skills/Customizations view if the new skills do not appear immediately.

## Engineering principles

The library consistently instructs agents to:

- Inspect the actual repository, framework version, dependencies, schema, and runtime before coding.
- Follow existing project conventions and make the smallest coherent change.
- Never invent methods, tables, columns, routes, APIs, or test results.
- Avoid unrequested dependency upgrades and broad rewrites.
- Use evidence and measurements instead of guessing.
- Protect production systems and customer data; obtain approval before destructive or production-impacting actions.
- Report exactly what changed and which checks were actually executed.

## Repository structure

```text
.
├── skills/                  # 21 independent Agent Skills
├── scripts/
│   ├── install.ps1           # Global or workspace installer
│   ├── uninstall.ps1         # Safe, confirmation-based removal
│   └── validate-skills.py    # Skill metadata and structure checks
├── docs/
│   ├── ARCHITECTURE.md
│   ├── CONTRIBUTING.md
│   └── INSTALLATION-AR.md
├── .github/workflows/        # Automated validation
├── CHANGELOG.md
├── CODE_OF_CONDUCT.md
├── CONTRIBUTING.md
├── LICENSE
└── SECURITY.md
```

## Validation

Run locally:

```powershell
python .\scripts\validate-skills.py
```

GitHub Actions runs the same validation on pushes and pull requests.

## Compatibility and scope

The skills are intentionally framework- and engine-aware. For example, Laravel instructions require checking the installed Laravel/PHP versions, and Oracle guidance explicitly warns against assuming MySQL syntax or cross-connection Eloquent behavior. They provide engineering workflows, not executable framework integrations.

## Contributing

Issues and pull requests are welcome. Please read [CONTRIBUTING.md](./CONTRIBUTING.md) and keep every skill focused, verifiable, and safe by default.

## License

MIT — see [LICENSE](./LICENSE).

---

<div align="center">

**Built for engineers who want AI assistance with engineering discipline.**

</div>
