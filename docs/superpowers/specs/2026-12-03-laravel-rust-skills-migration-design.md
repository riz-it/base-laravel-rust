# Laravel for Rust Skills Migration Design

## Intent

Migrate every skill recently copied into `.agents/skills` from a Laravel PHP project so each skill gives accurate, usable guidance for this Laravel for Rust application. Preserve the skill names and their cross-references so existing triggers continue to work, while removing assumptions about PHP, Eloquent, Spatie packages, Artisan-only commands, uppercase frontend directories, and starter-kit components that are not present in this repository. Add a mandatory project workflow that reads repository references and existing progress before work begins, then records verified changes when work finishes.

## Current State

The repository already has reliable Laravel for Rust skills for framework documentation, models, validation, authorization, queues, testing, and Inertia. Twelve additional skills contain project-specific Laravel PHP assumptions:

1. `inertia-react`
2. `laravel-activity-log`
3. `laravel-architecture`
4. `laravel-feature`
5. `laravel-rbac-feature`
6. `laravel-service-layer`
7. `laravel-soft-deletes`
8. `laravel-validation`
9. `progress-tracking`
10. `shadcn-datatable-server-side`
11. `shadcn-ui`
12. `theming-dynamic-color`

The copied skills currently refer to nonexistent paths and concepts such as `app/Http/Controllers`, `resources/js/Pages`, PHP Form Requests, Eloquent traits, Spatie packages, `php artisan`, Office/Student shells, and preinstalled shadcn primitives. Several files also contain a UTF-8 byte-order mark or mojibake characters that can interfere with skill discovery and readability.

The repository now also contains empty workflow destinations:

- `docs/references/` for third-party or integration documentation supplied by the user.
- `docs/progress/PROGRESS.md` for the newest-first project change log.
- `docs/progress/features/` for one current-state document per implemented feature.

These directories are not yet enforced by `AGENTS.md`, and the copied `progress-tracking` skill only covers end-of-task logging with PHP-oriented examples.

## Goals

- Keep all twelve skill names stable and rewrite them in place.
- Make the installed `laravel-rust` Markdown documentation the authority for backend APIs.
- Match the actual repository structure: `src/http/handlers`, `src/models`, `src/routes`, `database/migrations`, lowercase `resources/js/pages` and `resources/js/components`, Rust tests, Cargo commands, Inertia v3, React 19, TypeScript, Tailwind CSS v4, and Vite Plus.
- Make cross-cutting skills compose with the existing canonical Rust skills rather than restating or contradicting them.
- State honestly when a PHP package has no installed equivalent. Skills must require checking dependencies and framework documentation instead of inventing an API.
- Make shadcn guidance bootstrap-aware: the repository currently has no `components.json`, UI primitives, or shadcn support dependencies.
- Create a `project-workflow` skill and require it from `AGENTS.md` at the start of every user task.
- Read `docs/progress/PROGRESS.md`, the applicable feature progress file, and relevant files under `docs/references/` before planning or implementation.
- Update progress only after a material repository change has been verified; ordinary questions and read-only analysis do not create progress noise.
- Validate frontmatter, references, encoding, paths, commands, and forbidden PHP assumptions after the rewrite.

## Non-goals

- Do not implement RBAC, activity logging, soft deletion, dynamic theming, a DataTable, or a full shadcn component library in application code during this migration.
- Do not install application dependencies or run shadcn generators during the skill rewrite.
- Do not rewrite the existing canonical Laravel for Rust skills unless a broken cross-reference requires a narrowly scoped correction.
- Do not claim framework capabilities that are absent from the installed documentation.
- Do not introduce a mandatory service/repository/DTO architecture that conflicts with the repository's preference for lean handlers and direct, idiomatic Rust.
- Do not read every reference file blindly once `docs/references/` grows; route by filename, topic, and task relevance, then read selected documents completely.
- Do not edit user-supplied reference documents unless the user explicitly requests reference maintenance.
- Do not retroactively fabricate progress entries for historical work that was not verified in the current task.

## Approaches Considered

### 1. Rewrite in place and delegate to canonical skills — selected

Preserve every skill directory and trigger. Rewrite project-specific guidance, and turn overlapping skills into concise routers to the canonical Rust skill plus only the additional convention they own. This preserves compatibility and prevents duplicated rules from drifting.

### 2. Merge and delete duplicate skills

This would reduce maintenance, but existing cross-references and task triggers could stop resolving. The user rejected this in favor of preserving the full skill set.

### 3. Mechanical PHP-to-Rust replacement

This is quicker but unsafe. Spatie, Eloquent traits, Form Requests, controllers, and PHP transactions do not map mechanically to Laravel for Rust APIs.

## Migration Rules

### Source of truth

- Every backend-oriented skill must instruct the agent to use `writing-laravel-rust-apps` to locate version-matched framework documentation before choosing an API.
- Models, migrations, and queries delegate to `database-and-models`.
- Typed input and validation delegate to `validation-and-input`.
- Authentication and policies delegate to `auth-and-authorization`.
- Tests delegate to `testing-laravel-rust-apps`.
- Inertia server integration and frontend conventions delegate to `inertia-frontend`.
- Unknown or undocumented capabilities must be surfaced as design decisions, not filled with Laravel PHP behavior.
- Repository/system instructions and version-matched installed framework docs take precedence over third-party references when they conflict. A relevant user-supplied reference still must be read and the conflict reported rather than silently ignored.

### Mandatory task lifecycle

`AGENTS.md` will require `.agents/skills/project-workflow/SKILL.md` for every user task. The skill owns this lifecycle:

1. Classify the task as read-only or mutating and identify its feature/domain.
2. Read `docs/progress/PROGRESS.md` for recent project context.
3. Read the matching `docs/progress/features/<feature-slug>.md` when it exists.
4. Discover files under `docs/references/`, select those relevant to the task, and read each selected document completely before design or implementation.
5. Load the domain skills required by `AGENTS.md` and the task.
6. Perform and verify the work.
7. For a material change, invoke `progress-tracking` to prepend a factual global entry and create/update the feature current-state file. For read-only work, do not modify progress files.

The workflow must not claim that a reference was consulted unless it was actually read. When no relevant reference exists, it records no reference dependency and continues.

### Repository conventions

- Use lowercase `resources/js/pages`, `resources/js/components`, `resources/js/layouts`, and `resources/js/types`.
- Use resource-oriented Rust handlers with `index`, `show`, `create`, `store`, `edit`, `update`, and `destroy`; focused sub-resource handlers cover non-CRUD operations.
- Use `cargo run -- <command>` or the installed `laravel <command>`, never `php artisan`.
- Use `cargo test`, `cargo clippy --all-targets`, `cargo fmt`, `npm run types:check`, `npm run check`, and `npm run build` as appropriate.
- Do not assume Office/Site areas, a sidebar, a route helper, a toast library, a rich-text editor, or any component that inspection does not find.

### Duplication strategy

- `laravel-validation` becomes a compatibility/router skill that invokes `validation-and-input` and adds only naming/placement guidance relevant to full feature work.
- `inertia-react` delegates framework behavior to `inertia-frontend` and owns only page/component composition decisions that are not already covered there.
- `laravel-architecture`, `laravel-feature`, and `laravel-service-layer` must agree that services are optional cohesive Rust modules for real business operations, not mandatory wrappers around trivial CRUD.
- Cross-references may only name skills that exist in `.agents/skills`.

## Skill-by-Skill Design

### `inertia-react`

Describe the actual lowercase frontend layout, explicit page prop types, Inertia v3 navigation/forms, SSR-safe behavior, and component extraction. Remove copied Office/Student navigation rules. Delegate server integration to `inertia-frontend` and shadcn component choices to `shadcn-ui`.

### `laravel-activity-log`

Remove Spatie assumptions. Define audit logging as an optional application feature that must first inspect installed crates and framework docs. If no supported package exists, guide an explicit Rust implementation using a project-owned model/migration, immutable append operations, actor/subject metadata, redaction of secrets, transactions with the audited action, read-only UI, retention through scheduled work, and focused tests. Do not silently create the subsystem merely because a normal model is added.

### `laravel-architecture`

Replace controllers/Form Requests/Eloquent with the real request flow: route → middleware/extractor/validated input → resource handler → optional domain operation → model/query → response. Match `src/app.rs`, `src/routes`, `src/http/handlers`, `src/http/middleware`, `src/models`, events/listeners, and tests. Preserve the lightweight, no-speculative-abstraction rule.

### `laravel-feature`

Become the coordinating workflow for a complete Laravel for Rust feature. It must inspect sibling code and installed docs, define scope, invoke applicable canonical skills, choose resource-oriented handlers, add only relevant cross-cutting behavior, build Inertia UI using actual project conventions, verify with Rust and frontend commands, and update progress only after evidence exists. RBAC, activity logging, soft deletion, DataTables, and dynamic theming are conditional rather than universal.

### `laravel-rbac-feature`

Remove Spatie and PHP seeder assumptions. Require inspection of installed authorization support and current schema before selecting an implementation. Define the domain contract for roles, permissions, assignments, protected-role safeguards, policy enforcement, central permission identifiers, seed/idempotency strategy supported by this project, shared Inertia permission summaries, and authorization tests. Do not prescribe a crate or schema until verified.

### `laravel-service-layer`

Describe optional cohesive Rust modules/functions for reusable business rules, multi-model operations, or transactions. Keep HTTP extraction/responses and authorization at the handler/policy boundary. Permit direct model/query calls in lean handlers for trivial CRUD. No trait/repository indirection without a current need.

### `laravel-soft-deletes`

Remove Eloquent traits and route-model-binding assumptions. Require documentation/schema inspection. Define the behavior contract around a nullable deletion timestamp, default exclusion, explicit trashed/all scopes or typed query helpers, separate restore and permanent-delete handlers/policies, unique constraints, relationships, and tests. Use native framework support if documented; otherwise describe an explicit model/query implementation without pretending it is built in.

### `laravel-validation`

Act as a compatibility entry point to `validation-and-input`. Point to typed `Valid<T>` bodies, `Query<T>`, validation attributes, PATCH semantics, authorization hooks, and exact documentation. Contain no PHP examples or duplicate rule catalog.

### `progress-tracking`

Keep the requested progress log convention but make examples generic and use actual Rust/frontend paths and commands. Record only changes and verification that occurred. `docs/progress/PROGRESS.md` is a concise newest-first log; `docs/progress/features/<feature-slug>.md` is the current truth for a feature and is updated rather than duplicated. Progress records include status, summary, key files, verification actually run, references used, limitations, and follow-ups. A small fix may only need the global log when it does not change the feature's documented scope or behavior.

### New `project-workflow`

Create `.agents/skills/project-workflow/SKILL.md` as the always-loaded coordinator described under Mandatory task lifecycle. Its frontmatter trigger must cover every task in this repository, while `AGENTS.md` supplies the hard guarantee that agents read it even when automatic skill matching would not select it. It delegates domain work to existing skills and end-of-task records to `progress-tracking`; it does not duplicate their detailed instructions.

### Documentation folder contracts

- Initialize `docs/progress/PROGRESS.md` with a stable heading and a short explanation of newest-first entries.
- Add `docs/references/README.md` explaining that user-provided third-party documentation belongs under topic-oriented filenames or subdirectories, is read-only by default, and should include product/version/source metadata when known.
- Do not require a manually maintained reference index; file discovery must continue to work when the user drops in a new document without updating an index.

### `shadcn-datatable-server-side`

Keep server-side pagination, filtering, sorting, and search as the behavior contract. Replace PHP queries with typed Rust query guidance backed by installed docs, whitelist sortable fields using typed/enumerated input, cap page size, and return explicit paginator props. Use lowercase frontend paths. Require checking/installing TanStack Table and shadcn primitives only when the requested feature needs them.

### `shadcn-ui`

State that shadcn is not currently bootstrapped. Before reuse, inspect `components.json`, `package.json`, `resources/js/components/ui`, CSS tokens, and alias configuration. If bootstrap is authorized by the feature request, follow the current shadcn React/Tailwind v4 setup, add only needed primitives, preserve copied component ownership in the repository, use semantic tokens, and integrate with Inertia forms. Do not assume a starter-kit shell or components that do not exist.

### `theming-dynamic-color`

Separate static semantic shadcn tokens from an optional persisted runtime theme feature. Remove PHP migrations/middleware examples. For runtime theming, use Rust model/migration/validation/shared Inertia props based on installed docs, validate a safe color representation, apply variables at one stable root, preserve contrast tokens, and test server persistence plus frontend typing. Do not require a settings table for ordinary component work.

## Validation Strategy

1. Read every rewritten or created skill completely and verify its frontmatter has a matching directory/name and a focused trigger description.
2. Run static searches across the migrated skill set for forbidden stale assumptions: PHP code fences, `.php`, `php artisan`, Spatie, Eloquent, `resources/js/Pages`, `resources/js/Components`, copied Office/Student shell names, and mojibake.
3. Verify every referenced skill directory exists, including `project-workflow`.
4. Verify every documented repository path either exists now or is explicitly described as a conventional future path.
5. Use validation tooling provided by `skill-creator`/`writing-skills` when available.
6. Review each skill against `AGENTS.md`, the current project tree, package scripts, and version-matched Laravel for Rust documentation.
7. Test the workflow against three scenarios: a read-only question, a material feature change with a relevant reference, and a material change without a relevant reference. The expected outcome is context-first work with progress writes only for material changes.
8. Run a fresh review of the full migration. Any examples that claim an exact framework API must be traceable to the installed docs.

## Constraints and Risks

- This workspace has no accessible Git metadata, so the migration cannot rely on commits, branches, or Git diffs for recovery or review.
- Framework support for RBAC, audit logging, and soft deletion must be established from installed documentation during implementation. The safe fallback is behavior-oriented guidance plus explicit project-owned implementation, not an invented facade.
- Current shadcn CLI behavior can change. The rewritten skill should require consulting current official shadcn guidance when bootstrapping rather than freezing an unverified generator command.
- Rewriting all twelve skills is one coordinated documentation change; cross-references must be validated as a set.
- A skill description alone cannot guarantee activation on every prompt. The guarantee depends on the explicit mandatory rule added to `AGENTS.md`.

## Builder Decisions

The implementer may choose wording and example resource names, provided examples are concise, Rust/TypeScript-correct, and do not assert undocumented APIs. The implementer may split long skills into directly referenced local supporting files only if that materially improves clarity; no new skill names are needed.

## Completion Criteria

- All twelve copied skills are rewritten in place, `project-workflow` is created, and every skill is readable as UTF-8 without BOM/mojibake.
- No migrated skill instructs agents to use Laravel PHP APIs or nonexistent project structures.
- Canonical skills remain the source of truth for framework APIs.
- Cross-references resolve and do not create contradictory mandatory patterns.
- `AGENTS.md` requires `project-workflow` for every task, and that workflow consults relevant references plus current progress before work.
- Material verified changes update global and applicable feature progress; read-only tasks do not mutate progress.
- Static validation and skill-specific validation pass, with any unverifiable framework capability clearly qualified.
