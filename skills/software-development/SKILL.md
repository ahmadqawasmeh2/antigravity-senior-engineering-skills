---
name: software-development
description: Plan and deliver end-to-end software development work including requirements, user stories, implementation, integrations, UI/API behavior, data changes, testing, documentation, and release readiness. Use when building a feature, application, module, workflow, or improving an existing product.
---

# End-to-End Software Development

Treat software development as a complete delivery lifecycle: understand the need, shape a workable solution, implement it in the real project, verify behavior, and prepare it for safe use. Generating code is not the same as completing the task.

## 1. Understand the product requirement
- Identify the user, problem, desired outcome, and business rules.
- Convert broad requests into explicit functional requirements and acceptance criteria.
- Identify roles, permissions, primary and alternate flows, failure states, and audit needs.
- Clarify data ownership, lifecycle, retention, privacy, and integration boundaries.
- Separate MVP requirements from optional enhancements; do not silently expand scope.

## 2. Discover the existing system
- Inspect repository structure, framework/runtime versions, dependencies, architecture, conventions, and current implementation.
- Locate relevant routes/controllers/handlers, services, models, migrations, UI components, jobs, events, and tests.
- Understand API contracts, database relationships, authentication, authorization, and deployment constraints.
- Reuse established project patterns when sound; avoid introducing a second way to solve the same problem without reason.

## 3. Design before implementation
For non-trivial work, define the user flow; component responsibilities; data model, constraints, indexes, and migration approach; API/event contracts, validation, authorization, and error responses; loading, empty, success, validation, and failure UI states; external dependencies, timeouts, retries, idempotency, and failure handling; and security, performance, accessibility, localization, and observability requirements.

Prefer the least complex design that meets current requirements while leaving reasonable room for change. Record meaningful trade-offs.

## 4. Implement the complete vertical slice
- Implement connected backend, persistence, API, frontend, and background processing changes required by acceptance criteria.
- Keep business rules in an appropriate reusable layer rather than duplicating them across controllers, views, and clients.
- Validate untrusted input and enforce authorization at trusted server boundaries.
- Use transactions for related writes and define behavior for partial failure.
- Make asynchronous work retry-safe and idempotent where duplicate execution is possible.
- Provide useful, consistent error handling; do not expose internal exceptions or secrets.
- Ensure UI behavior is responsive, accessible, and consistent with the product.
- Update documentation, configuration examples, and API contracts when behavior changes.

## 5. Handle data changes safely
- Inspect the actual schema and database engine/version before writing SQL or migrations.
- Preserve existing data and compatibility; consider deployment order for code and schema changes.
- Add constraints and indexes based on access patterns, not guesswork.
- For large tables, consider lock duration, batching, backfills, query plans, and online migration options.
- Never run destructive or production-impacting data operations without explicit approval, backup strategy, and rollback/compensation plan.

## 6. Test behavior
- Add or update unit tests for domain rules and edge cases.
- Add integration tests for persistence, authorization, APIs, queues, and external boundaries as appropriate.
- Test critical user journeys and validation/error states at UI/browser level when tooling exists.
- Cover permission boundaries, duplicate submissions, concurrency, retries, and invalid states where relevant.
- Run relevant tests, static analysis, formatting, build, and migration checks available in the project.
- Report exact commands and observed outcomes. Never invent test results.

## 7. Prepare for release
- Review the diff and confirm all acceptance criteria are addressed.
- Identify required environment variables, secrets, queue workers, scheduler changes, infrastructure, and dependency updates.
- Provide deployment order, migration/backfill steps, health checks, monitoring signals, and rollback guidance where needed.
- Use feature flags or gradual rollout for risky behavior when appropriate.
- Ensure logs and metrics are useful without containing credentials or unnecessary personal data.

## 8. Definition of done
A task is complete only when requested behavior is implemented across affected layers; authorization, validation, errors, and edge cases are addressed; data and API compatibility implications are understood; relevant checks have run or are clearly marked blocked; documentation/configuration/release notes are updated where needed; and the final response states what changed, what was verified, and what remains.

If requirements are ambiguous, choose safe conventional defaults for reversible details and ask a focused question for decisions that materially affect scope, data, security, cost, or user experience.
