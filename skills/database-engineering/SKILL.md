---
name: database-engineering
description: Designs and changes relational schemas, queries, transactions, indexes, and data migrations safely across database engines. Use for schema design, data integrity, SQL troubleshooting, and large-table changes.
---

# Database Engineering

## Inspect before querying
- Identify the real engine and version, schema, connection, collation, timezone, constraints, indexes, triggers, and transaction behavior.
- Inspect table definitions and representative query plans. Do not assume MySQL, PostgreSQL, and Oracle semantics are interchangeable.
- Verify actual column names, types, nullability, precision, defaults, and key relationships.

## Data integrity
- Define primary keys, foreign keys, uniqueness, nullability, and check constraints according to business invariants and engine support.
- Use transactions for multi-step changes where supported.
- Define concurrency behavior for counters, balances, status transitions, and duplicate submissions.
- Use decimal/numeric types for money; avoid floating-point arithmetic for financial calculations.
- Define timezone and date-boundary semantics explicitly.

## Query engineering
- Prefer explicit columns over `SELECT *` in stable application queries.
- Use bound parameters.
- Check cardinality, selectivity, sort requirements, and query plans before adding indexes.
- Avoid unbounded reads and offset pagination on very large datasets where keyset pagination is more suitable.
- Watch for N+1 queries, implicit conversions, functions on indexed predicates, and oversized `IN` lists.
- Batch large jobs with deterministic ordering and checkpoints.

## Migrations and backfills
- Estimate rows, write volume, lock duration, index build cost, disk use, and replication impact.
- Separate schema expansion, data backfill, application cutover, and contraction when zero/low downtime matters.
- Make backfills restartable, observable, rate-limited, and idempotent.
- Define rollback and recovery before execution.
- Never run destructive SQL or production data changes without explicit approval.

## Output
Show the exact SQL and explain engine-specific assumptions. Include a safe read-only inspection query before a write query when appropriate.
