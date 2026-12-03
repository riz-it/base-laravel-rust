---
name: laravel-feature
description: Use when implementing a complete Laravel for Rust feature that coordinates backend resources, typed input, authorization, tests, Inertia React UI, verification, and progress records.
---

# Laravel for Rust Feature Workflow

Start with `project-workflow`, then use this skill to coordinate the applicable domain skills. Do not assume optional subsystems, frontend primitives, navigation shells, route helpers, or application areas that repository inspection does not find.

## 1. Inspect and Define

- Read relevant progress and user-supplied references through `project-workflow`.
- Inspect sibling routes, handlers, models, migrations, tests, pages, components, and styles.
- Load `writing-laravel-rust-apps` and read the version-matched guides for every backend capability involved.
- Define the resource, supported actions, inputs, relationships, authorization boundaries, UI surfaces, and verification commands.

## 2. Build the Backend

Use the applicable canonical skills:

- `database-and-models` for models, typed queries, migrations, relationships, and factories;
- `validation-and-input` for typed bodies, query parameters, and partial updates;
- `auth-and-authorization` for authentication and policies;
- `queues-and-workflows` for background or durable work; and
- `testing-laravel-rust-apps` for behavior-focused tests.

Organize handlers under `src/http/handlers/` around standard resource actions. Keep trivial CRUD direct and lean; use `laravel-service-layer` only for a cohesive reusable or multi-step business operation. Treat RBAC, audit logging, soft deletion, and other cross-cutting capabilities as conditional features that require dependency, schema, and documentation inspection.

## 3. Build the Inertia UI When Needed

Load `inertia-frontend` and `inertia-react`. Put pages in `resources/js/pages`, reusable components in `resources/js/components`, layouts in `resources/js/layouts`, and shared types in `resources/js/types` only when inspection confirms they are needed.

Use `shadcn-ui` only after its bootstrap checks. Use `shadcn-datatable-server-side` when a requested database-backed list benefits from server-side pagination, filtering, and sorting. Use semantic theme tokens and apply `theming-dynamic-color` only when persisted runtime theming is actually in scope.

## 4. Verify

Run the narrow behavior tests first, then the checks appropriate to the touched areas. Common commands include:

```text
cargo test
cargo clippy --all-targets
cargo fmt --check
npm run types:check
npm run check
npm run build
```

Record exact failures or limitations. Never claim an unobserved check passed.

## 5. Record Material Progress

After verified material changes, load `progress-tracking`. Prepend a factual global entry and update the feature current-state file only when its documented scope or behavior changed. Read-only work does not mutate progress records.

## Completion Check

- Sibling patterns and installed documentation were inspected.
- Resource handlers and optional domain operations follow `laravel-architecture`.
- Typed input and authorization are explicit.
- Optional cross-cutting behavior was added only when supported and requested.
- Frontend paths and components reflect the repository rather than a presumed starter kit.
- Relevant tests and checks were run and their actual results recorded.
