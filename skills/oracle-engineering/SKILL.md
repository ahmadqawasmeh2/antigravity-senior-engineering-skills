---
name: oracle-engineering
description: Works with Oracle Database SQL, PL/SQL, Laravel OCI8 integrations, Oracle data types, query limits, and cross-database behavior. Use when an application connects to Oracle or synchronizes Oracle data.
---

# Oracle Database Engineering

## Discover environment
- Identify Oracle Database version, client/OCI8 version, PHP extension, Laravel driver/package version, character set, NLS settings, schema owner, and connection configuration.
- Inspect the exact SQL, bind variables, execution plan, constraints, indexes, and data types.
- Verify behavior against version-matched Oracle documentation and the installed driver.

## SQL and PL/SQL
- Bind values; do not concatenate user input.
- Handle Oracle empty-string semantics (`''` is treated as `NULL` for character values).
- Account for `NUMBER` precision/scale, `DATE` versus `TIMESTAMP`, timezone behavior, CLOB/BLOB, and character-set conversion.
- Do not assume MySQL syntax, auto-increment behavior, pagination, upsert, or date functions work in Oracle.
- For `IN` lists, account for the Oracle version's expression limit; split/batch values or use collection/temp-table approaches appropriate to the environment.
- Avoid empty or dynamically generated invalid `ORDER BY` expressions; whitelist sortable columns.
- Check join cardinality and avoid accidental row multiplication.

## Laravel integration
- Inspect the exact `yajra/laravel-oci8` or other driver version and its supported Laravel/PHP matrix.
- Verify connection names, grammar support, sequence behavior, schema qualification, and transaction semantics.
- Do not assume Eloquent relationships across separate database connections behave like same-connection joins.
- Test pagination, date binding, booleans, nulls, and large parameter arrays against a real compatible Oracle environment when possible.

## Reliability
- Use bounded fetches and streaming/chunking for large result sets.
- Define retry behavior for transient connectivity failures without retrying non-idempotent writes blindly.
- Do not log credentials or sensitive row contents.
- State when a recommendation has not been verified against the target Oracle version.
