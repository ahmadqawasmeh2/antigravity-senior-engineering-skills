---
name: frontend-engineering
description: Builds and debugs accessible, responsive, maintainable web frontends using the project's existing framework and tooling. Use for Blade, JavaScript, TypeScript, CSS, forms, dashboards, and browser behavior.
---

# Frontend Engineering

## Inspect the stack
- Read package.json and lockfile; identify framework, bundler, CSS system, browser targets, and installed versions.
- Inspect existing layouts, components, design tokens, routing, state management, and asset pipeline.
- Do not introduce a new framework or styling system without a clear need and approval.

## Implementation
- Prefer reusable components when repetition or shared behavior justifies them.
- Keep business logic out of presentation where practical.
- Use semantic HTML, accessible labels, keyboard navigation, visible focus, and appropriate ARIA only when needed.
- Build responsive layouts from content needs; test narrow and wide viewports.
- Handle loading, empty, error, success, and disabled states.
- Validate forms on the server even when client-side validation exists.
- Avoid inline styles if the project uses centralized stylesheets or design tokens.
- Prevent XSS: render untrusted content safely and avoid unsafe HTML insertion.
- Clean up event listeners, subscriptions, and timers; avoid duplicate handlers.

## Browser debugging
- Inspect console errors, network requests, response payloads, status codes, CORS, cookies, and failed assets.
- Distinguish frontend errors from backend, proxy, DNS, TLS, and authentication failures.
- Use actual browser behavior as evidence; do not claim a visual issue is fixed without checking it.

## Quality
Check responsive behavior, accessibility basics, browser console, network failures, and production build. Preserve the existing visual language unless redesign is requested.
