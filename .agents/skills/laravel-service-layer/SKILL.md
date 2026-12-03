---
name: laravel-service-layer
description: Use when a Laravel for Rust feature needs a cohesive reusable business operation, multi-model coordination, a documented transaction boundary, or an external service integration.
---

# Optional Domain and Service Layer

Use `writing-laravel-rust-apps` to inspect installed documentation and sibling modules before selecting an API or location. A service layer is optional: trivial CRUD may call a model or typed query directly from a lean resource handler.

## Extract an Operation When It Earns a Boundary

Extract a cohesive Rust function or module when an operation:

- contains reusable business rules;
- coordinates multiple models or side effects;
- requires a transaction whose exact API has been verified in installed documentation;
- is shared by handlers, jobs, commands, or listeners; or
- integrates with an external system through a container-managed client.

Prefer plain async functions under `src/actions/` for application-owned domain operations. Use `src/services/` for established container services and external clients. Follow an existing domain module when the repository already has one.

## Boundary Rules

- Keep request extraction, policy checks, and HTTP responses in the handler or policy boundary.
- Pass typed validated values or domain types, not a raw request object.
- Return domain values or `laravel::Result<T>`, not Inertia pages or redirects.
- Keep the transaction around one complete business operation and include dependent writes that must succeed or fail together.
- Dispatch slow or retryable work through the documented queue/workflow facilities when appropriate.

Do not create a wrapper that only forwards one model call, a service type per CRUD verb, repository traits, or speculative interfaces. Test observable behavior through `testing-laravel-rust-apps`, with focused direct tests for reusable operations when HTTP coverage alone would hide important branches.
