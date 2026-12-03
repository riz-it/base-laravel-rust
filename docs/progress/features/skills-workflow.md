# Feature: Project Skills Workflow

## Status

Implemented and reviewed on 2026-12-03.

## Scope

- `AGENTS.md` requires `project-workflow` for every task.
- The workflow reads recent progress, an applicable feature current-state file, and only relevant user-supplied references before domain work.
- Read-only tasks do not write progress; verified material changes use `progress-tracking`.
- Twelve compatibility skills preserve their existing names while delegating exact Laravel for Rust mechanics to canonical skills and installed documentation.
- RBAC, activity logging, soft deletion, DataTables, shadcn, and runtime theming remain conditional on requested scope and repository capability inspection.

## Skill Set

- Coordinator: `.agents/skills/project-workflow/SKILL.md`
- Core workflow: `laravel-architecture`, `laravel-service-layer`, `laravel-validation`, `laravel-feature`
- Cross-cutting backend: `laravel-rbac-feature`, `laravel-activity-log`, `laravel-soft-deletes`
- Frontend: `inertia-react`, `shadcn-ui`, `shadcn-datatable-server-side`, `theming-dynamic-color`
- Progress: `progress-tracking`

## Documentation Contracts

- `docs/references/README.md` defines topic-based discovery, metadata guidance, and read-only-by-default handling.
- `docs/progress/PROGRESS.md` is the newest-first verified change log.
- Feature files under `docs/progress/features/` describe current state and are updated only when feature scope or behavior materially changes.

## Verification

- Manual UTF-8/frontmatter/trigger/forbidden-assumption/reference validator: passed for 13 migrated skills and 20 referenced skills.
- Exact Rust API claims checked against installed `laravel-rust 0.1.4` documentation: `Valid<T>`, `Query<T>`, `Sometimes<T>`, `Sometimes<Option<T>>`, `laravel::Result`, resource handler names, and forward-only migrations were supported.
- `npm run types:check`: passed.
- `npm run check`: failed only because existing `compose.yaml` formatting does not satisfy Vite Plus; this file was not changed by the migration and the same failure existed at baseline.
- Fresh whole-set review: no Critical findings; two Important findings were fixed and the validator returned green afterward.

## References

- `docs/superpowers/plans/2026-12-03-laravel-rust-skills-migration.md`
- `docs/superpowers/specs/2026-12-03-laravel-rust-skills-migration-design.md`
- Installed `laravel-rust 0.1.4` Markdown documentation located by `.agents/skills/writing-laravel-rust-apps/scripts/docs-path.sh`
- No task-specific user reference existed under `docs/references/`.

## Known Limitations and Follow-ups

- The workspace has no Git metadata, so branch, commit, diff-range, and Git-backed rollback checks were unavailable.
- The bundled skill validator could not start because its Python environment lacks `PyYAML`; dependencies were not installed because the migration plan forbids it. A workspace-local read-only validator covered frontmatter, names, descriptions, UTF-8/BOM, forbidden assumptions, and the required reference set.
- Existing `compose.yaml` formatting keeps `npm run check` red; address it separately if desired.
- Deferred minor: the workspace-local validator checks a declared reference set rather than extracting every in-text skill reference automatically.
- Deferred minor: `laravel-soft-deletes` lists cross-tenant isolation testing without qualifying it to tenant-scoped resources; the current application has no tenancy model.

## Changelog

- 2026-12-03 — Migrated twelve compatibility skills, added the mandatory project workflow, validated the skill graph, and completed fresh review fixes.
