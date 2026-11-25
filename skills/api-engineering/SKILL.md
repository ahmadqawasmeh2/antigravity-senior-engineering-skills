---
name: api-engineering
description: Designs, implements, secures, and troubleshoots REST APIs and service integrations. Use for Laravel APIs, request validation, authentication, pagination, versioning, webhooks, and API contracts.
---

# API Engineering

## Contract first
- Inspect existing routes, middleware, request validators, response resources, status codes, API versioning, and consumers.
- Define method, path, authentication, authorization, request schema, response schema, errors, idempotency, and compatibility.
- Do not invent endpoint paths or response fields; verify the implementation or specification.

## HTTP behavior
- Use HTTP methods and status codes consistently.
- Validate input and separately authorize the actor and resource.
- Return stable, documented error structures without leaking internals.
- Apply pagination, filtering, sorting, and maximum page sizes.
- Use idempotency keys or deduplication for retryable create/payment/webhook operations when required.
- Set timeouts and bounded retries for outbound calls; use backoff and circuit-breaking where appropriate.
- Verify TLS and certificate validation; never disable verification as a permanent fix.

## Security
- Authenticate and authorize every protected operation.
- Apply rate limits, input size limits, CORS policy, and safe file handling.
- Avoid mass assignment and object-level authorization failures.
- Store secrets securely and redact tokens/PII from logs.
- Validate webhook signatures and prevent replay where supported.

## Integration reliability
- Treat remote services as unreliable: timeout, partial failure, duplicate delivery, schema drift, and rate limits.
- Log correlation/request IDs and safe diagnostic context.
- Make webhook handlers idempotent and acknowledge only after durable handling strategy is clear.
- Document external dependency assumptions and failure behavior.

## Verification
Test success, validation failure, unauthenticated, unauthorized, not found, conflict, rate limit, timeout, duplicate request, and malformed payload cases as relevant.
