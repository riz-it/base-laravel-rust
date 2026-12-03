---
name: laravel-architecture
description: Use when deciding where Laravel for Rust routes, handlers, typed input, domain operations, models, policies, middleware, events, listeners, and tests belong.
---

# Laravel for Rust Architecture

Load `writing-laravel-rust-apps` and read the version-matched installed documentation before choosing a backend API. Inspect sibling files and keep the application’s established organization unless the requested feature needs a focused extension.

## Request Flow

```text
route
→ middleware and typed extractors
→ resource handler
→ optional cohesive domain operation
→ model or typed query
→ Inertia, redirect, or JSON response
```

Authorization remains explicit at the policy or handler boundary. Validation does not replace authorization; use `validation-and-input` for request input and `auth-and-authorization` for protected actions.

## Ownership

| Concern | Location |
| --- | --- |
| Application configuration and registrations | `src/app.rs` |
| Web, API, and channel routes | `src/routes/` |
| Resource-oriented HTTP handlers | `src/http/handlers/` |
| Reusable middleware | `src/http/middleware/` |
| Models, model policies, and factories | `src/models/` |
| Cohesive reusable domain operations | `src/actions/` or an existing domain module |
| External clients and container services | `src/services/` |
| Events and listeners | `src/events/`, `src/listeners/` |
| Feature and component tests | `tests/` |

Keep handlers on the standard `index`, `show`, `create`, `store`, `edit`, `update`, and `destroy` actions. Model a non-CRUD operation as a focused sub-resource handler rather than adding arbitrary verbs.

## Abstraction Boundary

Direct model or typed-query calls are appropriate for trivial CRUD in a lean handler. Extract a plain function or cohesive module when rules are reused, an operation coordinates multiple models, or a transaction makes the boundary meaningful. Keep HTTP extraction, authorization, and response construction outside that operation.

Do not introduce repository traits, DTO layers, mandatory service wrappers, or one-type-per-file structure without a current need. Verify database, validation, authorization, background-work, and Inertia details through their canonical skills and installed documentation.

## Verification

Run the narrow tests for the changed behavior, then the relevant repository checks such as `cargo test`, `cargo clippy --all-targets`, `cargo fmt --check`, `npm run types:check`, or `npm run check`.
