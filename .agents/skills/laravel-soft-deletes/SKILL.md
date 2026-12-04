---
name: laravel-soft-deletes
description: Use when a Laravel for Rust resource needs recoverable deletion, trashed-record queries, restoration, or a separately authorized permanent-delete operation.
---

# Conditional Soft Deletion

Do not assume built-in soft-delete behavior. Inspect `Cargo.toml` for installed crates and enabled features, then inspect the version-matched framework documentation, current schema, model definitions, query patterns, relationships, and uniqueness constraints. Load `writing-laravel-rust-apps`, `database-and-models`, `auth-and-authorization`, `validation-and-input`, and `testing-laravel-rust-apps`.

Use native support only when the installed documentation confirms its API and semantics. Otherwise implement the behavior explicitly with a nullable deletion timestamp and typed model/query operations; document that it is project-owned.

## Behavior Contract

- Ordinary queries exclude deleted rows by default through a verified native scope or an explicit project-owned query convention.
- Trashed-only and all-record views are explicit, permission-protected typed queries.
- Normal delete records the deletion timestamp and remains recoverable.
- Restore clears the deletion timestamp after its own authorization and domain checks.
- Permanent deletion is a separate, more sensitive action with independent authorization and an explicit confirmation surface.
- Relationships, cascading behavior, and dependent records have defined deletion and restoration semantics.
- Unique constraints state whether deleted values remain reserved or may be reused, and the database design enforces that choice.

## Resource Shape

Keep ordinary deletion in the resource `destroy` action. Model restore and permanent deletion as focused sub-resource handlers instead of custom verbs on the main handler. Do not expose deleted records through ordinary binding or lookup paths unless the operation explicitly requests them and authorizes access.

## Verification

Following `testing-laravel-rust-apps`, cover default exclusion, trashed/all filters, delete, restore, separately authorized permanent deletion, cross-tenant isolation for tenant-scoped resources, uniqueness behavior, relationships, and any audit interaction. Do not apply this convention to append-only logs, pivots, or resources whose retention rules require immediate deletion.
