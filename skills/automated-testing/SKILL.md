---
name: automated-testing
description: Plans, writes, runs, and diagnoses automated tests across unit, integration, feature, API, database, and browser layers. Use when implementing behavior, fixing bugs, or validating releases.
---

# Automated Testing

## Discover test setup
- Inspect composer/package manifests, test configuration, existing test conventions, factories, fixtures, database setup, CI workflow, and available browsers/services.
- Identify the project's actual test framework and supported version.
- Do not introduce a new testing framework without approval.

## Test design
- Derive tests from acceptance criteria and observable behavior.
- Cover happy path, boundaries, invalid input, authorization, missing resources, duplicate submissions, concurrency/retries where relevant, and external-service failures.
- Prefer deterministic tests; freeze time and isolate randomness when needed.
- Mock external systems at boundaries, but retain integration tests for critical contracts.
- Avoid over-mocking internal implementation details.
- Ensure tests fail for the bug before applying the fix when feasible.

## Data and environment
- Use isolated test databases and safe test credentials.
- Never point tests at production.
- Do not truncate shared databases or run destructive cleanup without explicit authorization.
- Keep tests independent and repeatable.

## Execution
- Run the narrowest relevant test first, then broader suites if practical.
- Capture exact command, exit code, and failures.
- Diagnose flaky tests rather than repeatedly rerunning until green.
- Do not alter assertions merely to make tests pass unless expected behavior has legitimately changed.

## Report
List tests added/changed, commands executed, pass/fail counts if actually available, skipped checks, and any environmental limitation.
