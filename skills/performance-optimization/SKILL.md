---
name: performance-optimization
description: Measures and improves application, database, API, and frontend performance without changing required behavior. Use for latency, throughput, memory, slow pages, high CPU, and scaling issues.
---

# Performance Optimization

## Measure first
- Establish baseline and target: p50/p95/p99 latency, throughput, error rate, CPU, memory, DB time, query count, payload size, and user impact.
- Identify environment and representative workload.
- Use profiler, traces, query logs, browser performance tools, and metrics where available.
- Do not optimize based solely on intuition.

## Find bottlenecks
- Separate application CPU, database, network, disk, queue, cache, and third-party latency.
- Inspect N+1 queries, missing/poor indexes, oversized payloads, repeated work, synchronous side effects, memory-heavy collections, and inefficient algorithms.
- Check cache hit rate, invalidation correctness, stampedes, and stale-data requirements.
- Evaluate queueing and concurrency, not just single-request speed.

## Optimize safely
- Make one focused change at a time and compare against baseline.
- Preserve business correctness, authorization, consistency, and observability.
- Bound memory and batch large datasets.
- Use caching only with explicit key, TTL, invalidation, and tenant/user isolation.
- Avoid premature micro-optimizations and unmeasured infrastructure changes.

## Verification
Repeat the same workload and compare results. Include trade-offs, regressions, and environmental differences. Never invent performance improvements or benchmarks.
