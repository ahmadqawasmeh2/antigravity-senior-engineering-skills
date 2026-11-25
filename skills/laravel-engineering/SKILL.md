---
name: laravel-engineering
description: Builds, diagnoses, and refactors Laravel applications using the exact installed Laravel and PHP versions. Use for routes, controllers, Form Requests, middleware, Eloquent, queues, events, notifications, scheduling, migrations, and Laravel-specific issues.
---

# Laravel Engineering

## Version-first rule
- Read `composer.json`, `composer.lock`, `php artisan --version`, and PHP version before using framework APIs.
- Respect the project's actual Laravel major/minor version. Laravel 8, 11, and 13 differ in bootstrapping, providers, middleware registration, conventions, and supported APIs.
- Consult version-matched official Laravel documentation when uncertain. Do not copy code from the latest docs into an older application without verifying compatibility.

## Repository inspection
- Inspect route definitions, service providers, middleware, model casts/scopes/relations, policies, Form Requests, resources, jobs, events, listeners, and existing tests relevant to the task.
- Follow existing project conventions and naming. Do not move logic into a new layer solely for stylistic preference.

## Implementation
- Validate input at the boundary using the project's established validation approach.
- Enforce authorization independently of validation.
- Keep controllers focused; extract business logic when it is reusable, complex, or needs isolated testing.
- Use Eloquent relationships correctly; verify relationship type, keys, connection, scopes, and cardinality.
- Avoid N+1 queries; use eager loading selectively and inspect generated query behavior.
- Use transactions for related database writes. Do not perform slow external network calls inside long database transactions.
- Make queued jobs safe for retries: idempotency, bounded retries, timeout, backoff, failure handling, and serialization of stable identifiers.
- Verify queue driver and worker behavior before assuming jobs run asynchronously. `sync` executes immediately.
- For scheduled tasks, inspect scheduler registration, timezone, overlap/locking behavior, server cron/task scheduler, and command output.
- Use framework facilities only when supported by the installed version and current project configuration.

## Migrations and data
- Inspect live schema and existing migrations before changing columns or indexes.
- Make migrations safe for the dataset size and database engine.
- Consider deploy order, old/new application compatibility, locks, backfills, rollback, and backups.
- Never run migrations or data-changing commands against production without explicit approval.

## Verification
- Run focused PHPUnit/Pest tests, relevant Artisan commands, and static analysis if configured.
- Inspect logs and SQL behavior when debugging.
- Report unrun checks honestly. Never invent artisan output.
