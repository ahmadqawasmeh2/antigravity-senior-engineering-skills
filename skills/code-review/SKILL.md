---
name: code-review
description: Reviews code changes for correctness, regressions, security, performance, maintainability, and compatibility. Use before merging, deploying, or accepting an implementation.
---

# Code Review

Review the diff and surrounding code, not just isolated changed lines.

## Review order
1. Understand the requirement and acceptance criteria.
2. Inspect the complete diff and relevant callers/callees.
3. Verify assumptions against actual schema, contracts, framework versions, and configuration.
4. Check correctness and edge cases.
5. Check authorization, validation, injection, secrets, and data exposure.
6. Check transactions, concurrency, retries, idempotency, and failure handling.
7. Check query count, memory use, algorithmic cost, and large-data behavior.
8. Check backward compatibility and deployment/migration order.
9. Check tests and missing coverage.

## Findings
- Report only actionable findings.
- Sort by severity: Critical, High, Medium, Low.
- For each finding include file/line, concrete scenario, impact, and recommended correction.
- Do not report style preferences as bugs.
- Do not invent line numbers or claim a vulnerability without a plausible exploit path.
- If no issue is found, state review scope and remaining limitations; do not imply exhaustive proof.

## Special attention
Look for mass assignment, broken object-level authorization, unsafe SQL, XSS, CSRF, SSRF, path traversal, insecure file upload, race conditions, duplicate jobs, timezone bugs, precision loss in money, N+1 queries, unbounded loops, and destructive migrations.
