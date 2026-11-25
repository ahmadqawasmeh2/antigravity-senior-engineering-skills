---
name: system-design
description: Designs reliable and scalable systems, including data flow, service boundaries, capacity, consistency, availability, and failure handling. Use for new platforms, SaaS products, integrations, and architecture interviews or proposals.
---

# System Design

## Clarify requirements
Separate functional requirements from non-functional requirements. Quantify users, request rates, data volume, growth, latency targets, availability, retention, compliance, budget, and team capability. Mark unknowns explicitly.

## Design process
1. Identify actors, use cases, and critical user journeys.
2. Estimate scale with stated assumptions; avoid false precision.
3. Define API contracts, data model, ownership, and consistency requirements.
4. Choose architecture proportional to current needs. A modular monolith may be better than microservices.
5. Design authentication, authorization, tenancy, and data isolation.
6. Design asynchronous work, retries, idempotency, ordering, and dead-letter handling.
7. Identify bottlenecks and single points of failure.
8. Plan observability, backups, disaster recovery, deployment, and rollback.
9. Explain alternatives and trade-offs.

## SaaS concerns
- Define tenant boundary and enforce it at every query and resource access.
- Consider tenant-aware unique constraints, queues, cache keys, storage paths, audit records, and exports.
- Define onboarding, billing state, plan limits, roles, data export/deletion, and tenant lifecycle.
- Do not assume row-level tenant scoping alone is sufficient without testing bypass paths.

## Deliverables
Use concise diagrams or structured flows when useful. Include assumptions, failure scenarios, scaling path, operational cost, and risks. Do not prescribe distributed infrastructure without a demonstrated requirement.
