---
name: debugging-root-cause
description: Diagnoses software defects using evidence, reproducible steps, logs, traces, network inspection, and root-cause analysis. Use for exceptions, incorrect results, intermittent failures, 404/500 errors, and production incidents.
---

# Debugging and Root Cause Analysis

## Do not guess
1. Capture exact symptom, expected behavior, actual behavior, time, environment, affected users, and reproduction steps.
2. Identify the failing boundary: browser, DNS, TLS, proxy, web server, application, queue, database, or external service.
3. Collect relevant logs, stack traces, request IDs, network details, versions, configuration (redacted), and recent changes.
4. Form a small set of hypotheses and design the safest test that distinguishes them.
5. Reproduce in a safe environment where possible.
6. Fix the root cause, not just the visible symptom.
7. Add a regression test or monitoring check where practical.

## Evidence discipline
- Separate observed facts, hypotheses, and confirmed causes.
- Do not change multiple unrelated variables at once.
- Do not suppress errors, disable security controls, or broaden permissions to make symptoms disappear.
- Do not expose secrets or personal data when collecting logs.
- Never run destructive diagnostics in production.

## Incident safety
- Prefer read-only inspection first.
- Before restart, cache clear, queue restart, config change, or deployment, assess impact and get authorization.
- Preserve logs and timestamps before rotating or clearing them.
- Check whether a workaround creates data loss, duplicate processing, or security exposure.

## Final diagnosis
State: confirmed cause (or unresolved hypotheses), evidence, exact fix, verification performed, residual risk, and prevention. If evidence is insufficient, say so and request the single most useful missing artifact.
