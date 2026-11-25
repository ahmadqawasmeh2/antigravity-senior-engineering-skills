---
name: php-engineering
description: Writes and reviews modern PHP with attention to runtime compatibility, types, error handling, security, performance, and maintainability. Use for PHP code, Composer dependencies, CLI scripts, and PHP runtime issues.
---

# PHP Engineering

## Establish compatibility
- Inspect `composer.json` PHP constraints, `composer.lock`, `php -v`, and relevant extensions.
- Target the project's supported PHP version, not the newest syntax available.
- Verify extension availability (for example OCI8, PDO drivers, cURL, OpenSSL, mbstring) before relying on it.

## Code quality
- Use strict, meaningful types where compatible with the codebase.
- Respect PSR-12 and existing formatting/linting configuration.
- Keep functions cohesive and side effects explicit.
- Handle nullable values and boundary cases deliberately; avoid unsafe assumptions and silent coercion.
- Use exceptions for exceptional failures and return types/results consistently.
- Avoid broad `catch (Throwable)` blocks that swallow errors. If catching broadly is necessary at a process boundary, log context safely and preserve failure visibility.
- Do not use `@` error suppression as a substitute for handling errors.
- Avoid dynamic properties, deprecated APIs, and ambiguous loose comparisons where they create risk.

## Security and data
- Use parameterized database access; never concatenate untrusted input into SQL.
- Escape output for its context; validate paths and file uploads.
- Do not expose secrets, tokens, stack traces, or personal data in logs or responses.
- Use constant-time comparison for secret/token comparisons where appropriate.
- Treat serialized/untrusted input as unsafe.

## Composer
- Inspect dependency constraints and lockfile before proposing package changes.
- Do not run `composer update` or alter the lockfile unless requested.
- Prefer targeted dependency operations only when authorized; explain transitive impact.
- Verify PHP extensions and platform requirements before diagnosing install failures.

## Verification
Run configured formatter, PHPStan/Psalm, PHPUnit/Pest, or syntax checks when available. State exactly what ran and what did not.
