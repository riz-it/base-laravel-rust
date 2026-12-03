---
name: laravel-rbac-feature
description: Use when a Laravel for Rust feature needs roles, permissions, assignments, protected-role safeguards, permission seeding, policy enforcement, or permission-aware Inertia props.
---

# Conditional RBAC Feature

Do not assume an authorization package or schema. Before design or implementation:

1. Inspect `Cargo.toml`, installed crates, current models, migrations, schema, and existing permission identifiers.
2. Load `writing-laravel-rust-apps` and read the installed authorization documentation.
3. Load `database-and-models`, `auth-and-authorization`, `validation-and-input`, and `testing-laravel-rust-apps`.

If installed, documented support fits the requested behavior, use it. Otherwise make the project-owned roles and permissions design explicit before creating models or migrations; never fill a documentation gap with an API from another framework.

## Domain Contract

An RBAC implementation should define:

- stable permission identifiers tied to protected application actions;
- roles, permissions, role-permission assignments, and user-role assignments appropriate to the existing user model;
- central registration or an idempotent seed/bootstrap strategy supported by this project;
- safeguards for protected roles and assignments, including preventing accidental loss of the last administrative path;
- policy enforcement on the server for every protected read and mutation; and
- a minimal shared Inertia permission summary for presentation only, never as the authorization boundary.

Keep authorization at policies or handler boundaries through `auth-and-authorization`. A hidden button is not access control. Validate identifiers and assignment inputs through typed request structures, and use a documented transaction for multi-record assignment changes.

## Resource Shape

Use resource-oriented handlers for role and permission management. Model assignment and revocation as focused sub-resources when they do not fit ordinary CRUD. Keep permission constants or identifiers in one discoverable application-owned location rather than scattering string literals.

## Tests

Follow `testing-laravel-rust-apps` and cover applicable behavior:

- guest access;
- authenticated access without the permission;
- permitted access;
- invalid or unknown assignments;
- protected-role safeguards;
- idempotent bootstrap behavior; and
- persistence of assignment changes.

Do not add RBAC to an unrelated feature merely because this skill exists. Apply it only when the requested resource is protected by the selected authorization design.
