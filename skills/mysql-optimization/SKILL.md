---
name: mysql-optimization
description: Diagnoses and optimizes MySQL or MariaDB queries, indexes, transactions, and large-table workloads using measured evidence. Use for slow queries, schema tuning, deadlocks, and high-volume Laravel applications.
---

# MySQL and MariaDB Optimization

## Establish facts
- Capture `SELECT VERSION()`, storage engine, table DDL, indexes, row estimates, SQL mode, charset/collation, and relevant server settings.
- Distinguish MySQL from MariaDB and verify version-specific syntax and optimizer behavior.
- Obtain the exact query and representative parameters. Do not optimize from a query fragment alone.

## Measure
- Use `EXPLAIN`; use `EXPLAIN ANALYZE` only if supported and safe for the environment.
- Inspect slow query logs, Performance Schema, rows examined, temporary tables, filesort, lock waits, and actual latency.
- Compare before/after with representative data and concurrency.

## Indexing
- Design composite indexes around equality predicates, range predicates, join keys, and ordering; verify leftmost-prefix usefulness.
- Avoid redundant indexes and excessive write amplification.
- Consider covering indexes only when their size and write cost are justified.
- Do not add indexes blindly based on individual columns.

## Large datasets
- Prefer bounded batches with stable keyset checkpoints.
- Avoid loading hundreds of thousands of records into application memory.
- Evaluate online DDL support for the exact version and operation; never assume ALTER TABLE is non-blocking.
- Plan archival/partitioning only when access patterns and operational capability justify it.

## Correctness
- Preserve transaction isolation and locking semantics.
- Check for deadlocks and retry only safe idempotent transactions.
- Use DECIMAL for money and explicit precision/rounding rules.
- Check `ONLY_FULL_GROUP_BY`, timezone, collation, and implicit casts.

Provide evidence-based recommendations and a rollback plan for schema changes.
