---
name: laravel-activity-log
description: Use when a Laravel for Rust feature requires an auditable record of actors, actions, subjects, changes, authentication events, or other security-relevant activity.
---

# Conditional Activity Logging

Treat audit logging as an explicit subsystem, not an automatic requirement for every model. First inspect installed crates, `Cargo.toml`, schema, models, and version-matched documentation through `writing-laravel-rust-apps`. Use `database-and-models`, `auth-and-authorization`, `queues-and-workflows`, and `testing-laravel-rust-apps` for exact mechanics.

If installed and documented audit support meets the requirement, follow it. Otherwise design a project-owned model and forward migration explicitly rather than inventing a facade.

## Audit Record Contract

Records should be immutable append-only facts with the fields needed by the domain, such as:

- action and timestamp;
- actor identity and actor kind when known;
- subject type and stable subject identifier;
- request or correlation metadata when useful and safe; and
- a bounded description of relevant before/after changes.

Never store passwords, tokens, session values, authorization headers, raw secret material, or unnecessary personal data. Redact secret fields before serialization and allow-list change metadata rather than dumping whole request or model payloads.

## Write Boundary

Append the audit record in the same documented transaction as the audited business mutation when both must remain consistent. Pass actor and subject context explicitly to background work; do not rely on ambient request state in a job or command. Logging failures and retry behavior must be an intentional domain decision rather than silently swallowing evidence.

## Reading and Retention

An activity-log UI is read-only, newest-first, permission-protected, and paginated on the server. Do not expose edit or user-driven delete operations. If retention is required, implement a documented scheduled job or action with a clear policy, bounded batches, authorization outside the UI, and direct tests.

Test secret redaction, immutable behavior, actor/subject attribution, transaction failure behavior, authorized read access, and any retention logic. Coordinate deletion and restoration events with `laravel-soft-deletes` only when both optional subsystems are actually enabled.
