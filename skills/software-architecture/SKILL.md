---
name: software-architecture
description: Evaluates and evolves application architecture, module boundaries, dependency direction, design patterns, and maintainability. Use for architecture reviews, refactors, service-layer design, and complex feature planning.
---

# Software Architecture

Design for the actual system, team, constraints, and expected change—not for theoretical purity.

## Discovery
- Map application entry points, modules, domain concepts, persistence boundaries, external integrations, and background processing.
- Identify existing conventions and architectural style before recommending a pattern.
- Trace dependencies and data ownership. Look for circular dependencies, duplicated rules, god classes, leaky abstractions, and hidden coupling.
- Establish non-functional needs: scale, latency, availability, security, auditability, operability, and delivery constraints.

## Design principles
- Keep business rules explicit and close to the domain they govern.
- Separate transport concerns (HTTP/controllers/UI) from business decisions and persistence details where the project benefits from it.
- Use dependency inversion when it reduces real coupling; do not create interfaces for every class by default.
- Prefer cohesive modules and clear ownership over arbitrary layers.
- Keep transactions and consistency boundaries explicit.
- Make side effects visible: emails, SMS, queues, files, external API calls, and events.
- Design idempotency and retry behavior for operations that may execute more than once.
- Use patterns only when they solve a demonstrated problem.

## Before a refactor
1. Define current behavior and compatibility requirements.
2. Identify callers, consumers, data dependencies, and tests.
3. Propose incremental steps with observable checkpoints.
4. Preserve behavior unless a change is requested.
5. Avoid mixing structural refactoring with business-rule changes.

## Deliverables
For significant decisions, provide a concise architecture note: context, options, chosen approach, trade-offs, failure modes, and migration path. Do not claim an architecture is scalable without stating the assumptions and bottlenecks considered.
