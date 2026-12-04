# Feature: Project Skills Workflow

## Status

Implemented, reviewed, and follow-ups closed on 2026-12-03.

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

- Manual UTF-8/frontmatter/trigger/forbidden-assumption/reference validator: passed for 13 migrated skills, 20 required skills, and 16 references extracted from skill text.
- Official Codex `quick_validate.py`: all 13 migrated skills passed in Python UTF-8 mode after installing PyYAML 6.0.4.
- Exact Rust API claims checked against installed `laravel-rust 0.1.4` documentation: `Valid<T>`, `Query<T>`, `Sometimes<T>`, `Sometimes<Option<T>>`, `laravel::Result`, resource handler names, and forward-only migrations were supported.
- `npm run types:check`: passed.
- `npm run check`: passed after applying the repository formatter to `compose.yaml`.
- Fresh whole-set review: no Critical findings; two Important findings were fixed and the validator returned green afterward.

## References

- `docs/superpowers/plans/2026-12-03-laravel-rust-skills-migration.md`
- `docs/superpowers/specs/2026-12-03-laravel-rust-skills-migration-design.md`
- Installed `laravel-rust 0.1.4` Markdown documentation located by `.agents/skills/writing-laravel-rust-apps/scripts/docs-path.sh`
- No task-specific user reference existed under `docs/references/`.

## Known Limitations and Follow-ups

None.

## Changelog

- 2026-12-03 — Migrated twelve compatibility skills, added the mandatory project workflow, validated the skill graph, and completed fresh review fixes.
- 2026-12-03 — Closed the remaining validator, tenancy wording, official validation, and repository-formatting follow-ups.
