# Laravel for Rust Skills Migration Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Rewrite all twelve copied Laravel PHP skills in place and add a mandatory project workflow so every task uses current references and progress context in this Laravel for Rust + Inertia application.

**Architecture:** Preserve each copied skill name and directory, but make the existing Laravel for Rust skills the canonical source for framework behavior. Add `project-workflow` as the always-loaded coordinator through `AGENTS.md`, then rewrite the copied skills in coherent groups and validate the complete skill graph, task lifecycle, and encoding as one unit.

**Tech Stack:** Markdown Codex skills, Laravel for Rust, Rust, Inertia v3, React 19, TypeScript, Tailwind CSS v4, Vite Plus, shadcn/ui conventions

**Spec:** `docs/superpowers/specs/2026-12-03-laravel-rust-skills-migration-design.md`

## Global Constraints

- Preserve all twelve skill directory names and frontmatter `name` values.
- Require `.agents/skills/project-workflow/SKILL.md` from `AGENTS.md` for every user task.
- Read recent progress, applicable feature progress, and relevant user-supplied references before planning or implementation.
- Keep files under `docs/references/` read-only unless the user explicitly requests reference maintenance.
- Record only verified material changes; read-only tasks must not mutate progress files.
- Treat version-matched installed `laravel-rust` Markdown documentation as authoritative for backend APIs.
- Do not install dependencies or implement application features during the skill migration.
- Do not invent Laravel for Rust APIs or mechanically translate Laravel PHP APIs.
- Use lowercase frontend paths: `resources/js/pages`, `resources/js/components`, `resources/js/layouts`, and `resources/js/types`.
- Keep services optional for cohesive business operations; do not mandate wrappers around trivial CRUD.
- Do not assume starter-kit layouts, shadcn primitives, route helpers, toast libraries, or domain areas that repository inspection does not find.
- The workspace has no Git metadata; do not attempt commits or branch/worktree operations.

## Review Focus

- A migrated skill must never direct an agent to a PHP/Spatie/Eloquent API merely because the requested behavior resembles Laravel PHP.
- Cross-referenced skills must exist and overlapping skills must not issue contradictory instructions.
- Conditional capabilities such as RBAC, audit logging, soft deletion, and runtime theming must require dependency/documentation inspection before implementation.
- Frontend skills must distinguish the current unbootstrapped shadcn state from a repository where primitives already exist.
- Examples and validation commands must remain usable on this Windows workspace without Git metadata.
- The always-loaded workflow must not read every reference blindly or write progress entries for ordinary questions.

---

### Task 1: Mandatory project context and progress lifecycle

**Files:**
- Create: `.agents/skills/project-workflow/SKILL.md`
- Modify: `AGENTS.md`
- Create: `docs/references/README.md`
- Modify: `docs/progress/PROGRESS.md`

**Interfaces:**
- Consumes: repository instructions plus the existing `docs/references/` and `docs/progress/` directories
- Produces: the mandatory pre-task context workflow consumed by every later task and delegates verified writes to `progress-tracking`

- [ ] **Step 1: Capture missing workflow enforcement as RED**

Run:

```powershell
rg -n "project-workflow|docs/references|docs/progress/PROGRESS\.md" AGENTS.md
```

Expected: exit code 1 with no matches.

- [ ] **Step 2: Create the project workflow contract**

Create `project-workflow` with the lifecycle in the spec: classify task, read global and applicable feature progress, discover and fully read relevant references, load domain skills, work and verify, then invoke `progress-tracking` only for material changes. Add the mandatory invocation rule to `AGENTS.md`, initialize the progress heading, and document reference placement/read-only/version metadata conventions in `docs/references/README.md`.

- [ ] **Step 3: Verify workflow enforcement and documentation**

Run:

```powershell
rg -n "project-workflow|docs/references|docs/progress/PROGRESS\.md|read-only|material" AGENTS.md .agents/skills/project-workflow/SKILL.md docs/references/README.md docs/progress/PROGRESS.md
```

Expected: exit code 0 with the mandatory trigger, pre-task context sources, reference safety rule, and material-change boundary represented.

---

### Task 2: Core architecture and feature workflow skills

**Files:**
- Modify: `.agents/skills/laravel-architecture/SKILL.md`
- Modify: `.agents/skills/laravel-service-layer/SKILL.md`
- Modify: `.agents/skills/laravel-validation/SKILL.md`
- Modify: `.agents/skills/laravel-feature/SKILL.md`

**Interfaces:**
- Consumes: canonical guidance from `writing-laravel-rust-apps`, `database-and-models`, `validation-and-input`, `auth-and-authorization`, `testing-laravel-rust-apps`, and `inertia-frontend`
- Produces: the common Rust request flow and orchestration rules referenced by Tasks 3–5

- [ ] **Step 1: Capture the stale-guidance RED check**

Run:

```powershell
rg -n -i "php artisan|```php|Form Request|app/Http|routes/web\.php|resources/js/(Pages|Components)|Spatie|Eloquent|Office|Student" .agents/skills/laravel-architecture/SKILL.md .agents/skills/laravel-service-layer/SKILL.md .agents/skills/laravel-validation/SKILL.md .agents/skills/laravel-feature/SKILL.md
```

Expected: exit code 0 with matches proving the copied guidance is not yet compatible.

- [ ] **Step 2: Rewrite the four core skills**

Implement the Task 1 skill-by-skill requirements from the spec. `laravel-validation` must be a concise compatibility router to `validation-and-input`; the other three must share the same resource-handler → optional cohesive domain operation → model/query architecture.

- [ ] **Step 3: Verify stale guidance is gone**

Run the Step 1 command again.

Expected: exit code 1 with no matches.

- [ ] **Step 4: Verify required Rust conventions are present**

Run:

```powershell
rg -n "src/http/handlers|validation-and-input|writing-laravel-rust-apps|cargo test|resources/js/pages" .agents/skills/laravel-architecture/SKILL.md .agents/skills/laravel-service-layer/SKILL.md .agents/skills/laravel-validation/SKILL.md .agents/skills/laravel-feature/SKILL.md
```

Expected: exit code 0 with each convention represented in its owning skill and no mandatory service wrapper for trivial CRUD.

---

### Task 3: Backend cross-cutting feature skills

**Files:**
- Modify: `.agents/skills/laravel-rbac-feature/SKILL.md`
- Modify: `.agents/skills/laravel-activity-log/SKILL.md`
- Modify: `.agents/skills/laravel-soft-deletes/SKILL.md`

**Interfaces:**
- Consumes: Task 2 architecture rules plus canonical model, authorization, queue, validation, and testing skills
- Produces: conditional behavior contracts for RBAC, immutable audit logging, and soft deletion

- [ ] **Step 1: Capture the package/API-assumption RED check**

Run:

```powershell
rg -n -i "Spatie|```php|\.php|php artisan|Eloquent|SoftDeletes|activity\(\)|app/Http|resources/js/Pages|withTrashed|onlyTrashed|forceDelete" .agents/skills/laravel-rbac-feature/SKILL.md .agents/skills/laravel-activity-log/SKILL.md .agents/skills/laravel-soft-deletes/SKILL.md
```

Expected: exit code 0 with stale package and PHP API assumptions.

- [ ] **Step 2: Rewrite RBAC, activity log, and soft-delete skills**

Implement the Task 2 requirements from the spec. Each skill must start with installed dependency/documentation/schema inspection, define behavior and safety invariants, delegate exact framework mechanics to canonical skills, and distinguish native documented support from an explicit project-owned implementation.

- [ ] **Step 3: Verify package/API assumptions are gone**

Run the Step 1 command again.

Expected: exit code 1 with no matches.

- [ ] **Step 4: Verify safety contracts and conditional language**

Run:

```powershell
rg -n -i "installed|documentation|database-and-models|auth-and-authorization|testing-laravel-rust-apps|secret|immutable|restore|permanent" .agents/skills/laravel-rbac-feature/SKILL.md .agents/skills/laravel-activity-log/SKILL.md .agents/skills/laravel-soft-deletes/SKILL.md
```

Expected: exit code 0, including dependency/documentation checks, secret redaction, immutable audit records, and distinct restore/permanent-delete behavior.

---

### Task 4: Inertia, shadcn, DataTable, and theming skills

**Files:**
- Modify: `.agents/skills/inertia-react/SKILL.md`
- Modify: `.agents/skills/shadcn-ui/SKILL.md`
- Modify: `.agents/skills/shadcn-datatable-server-side/SKILL.md`
- Modify: `.agents/skills/theming-dynamic-color/SKILL.md`

**Interfaces:**
- Consumes: Task 2 feature workflow, `inertia-frontend`, and Task 3 conditional backend contracts
- Produces: bootstrap-aware frontend guidance using lowercase paths and semantic tokens

- [ ] **Step 1: Capture copied starter-kit/PHP assumptions as RED**

Run:

```powershell
rg -n -i "```php|\.php|resources/js/(Pages|Components|Layouts)|Office|Student|AppContent|app-sidebar|nav-main|already defines|project uses shadcn|Inertia::render|Request \$request" .agents/skills/inertia-react/SKILL.md .agents/skills/shadcn-ui/SKILL.md .agents/skills/shadcn-datatable-server-side/SKILL.md .agents/skills/theming-dynamic-color/SKILL.md
```

Expected: exit code 0 with copied assumptions that are false for this repository.

- [ ] **Step 2: Rewrite the four frontend skills**

Implement the Task 3 requirements from the spec. The shadcn skill must explicitly inspect `components.json`, `package.json`, `resources/js/components/ui`, `resources/css/app.css`, and the `@/*` alias before deciding whether to reuse or bootstrap. DataTable guidance must use typed Rust query input and whitelisted sorting without asserting an undocumented query API.

- [ ] **Step 3: Verify copied assumptions are gone**

Run the Step 1 command again.

Expected: exit code 1 with no matches.

- [ ] **Step 4: Verify actual frontend paths and bootstrap guards**

Run:

```powershell
rg -n "resources/js/pages|resources/js/components|components\.json|package\.json|inertia-frontend|Tailwind CSS v4|typed|whitelist|semantic" .agents/skills/inertia-react/SKILL.md .agents/skills/shadcn-ui/SKILL.md .agents/skills/shadcn-datatable-server-side/SKILL.md .agents/skills/theming-dynamic-color/SKILL.md
```

Expected: exit code 0 with lowercase paths, shadcn bootstrap detection, typed server inputs, sort whitelisting, and semantic theme tokens.

---

### Task 5: Progress tracking and whole-set validation

**Files:**
- Modify: `.agents/skills/progress-tracking/SKILL.md`
- Create: `docs/progress/features/skills-workflow.md`
- Modify: `docs/progress/PROGRESS.md`
- Verify: `project-workflow` plus all twelve migrated `.agents/skills/*/SKILL.md` files named in the spec

**Interfaces:**
- Consumes: the completed Task 1–4 skill set and actual project verification commands
- Produces: factual Rust-oriented progress records and a validated, internally consistent thirteen-skill graph

- [ ] **Step 1: Capture stale progress examples as RED**

Run:

```powershell
rg -n -i "\.php|php artisan|Spatie|app/Http|resources/js/Pages|Controller|Form Request|PolicySeeder|RoleSeeder" .agents/skills/progress-tracking/SKILL.md
```

Expected: exit code 0 with stale PHP-oriented progress examples.

- [ ] **Step 2: Rewrite progress tracking**

Use actual Rust/frontend paths and commands, keep logs factual and newest-first, require recorded limitations for blocked verification, and only require per-feature files when scope or behavior materially changes.

- [ ] **Step 3: Verify the progress skill is Rust-oriented**

Run the Step 1 command again.

Expected: exit code 1 with no matches.

- [ ] **Step 4: Normalize and validate skill files using the skill-authoring workflows**

Load `skill-creator` and `superpowers:writing-skills`, run every validator or evaluation tool they require against the twelve migrated directories, and fix frontmatter, encoding, trigger descriptions, or structural findings. Save all skill files as UTF-8 without a byte-order mark and remove mojibake.

- [ ] **Step 5: Verify all skill references resolve**

Run:

```powershell
for %S in (project-workflow writing-laravel-rust-apps database-and-models validation-and-input auth-and-authorization testing-laravel-rust-apps inertia-frontend queues-and-workflows inertia-react laravel-activity-log laravel-architecture laravel-feature laravel-rbac-feature laravel-service-layer laravel-soft-deletes laravel-validation progress-tracking shadcn-datatable-server-side shadcn-ui theming-dynamic-color) do @if not exist ".agents\skills\%S\SKILL.md" (echo Missing %S& exit /b 1)
```

Expected: exit code 0 with no `Missing` output.

- [ ] **Step 6: Run whole-set forbidden-assumption and encoding checks**

Run:

```powershell
rg -n -i "php artisan|```php|Spatie|Eloquent|app/Http|routes/web\.php|resources/js/(Pages|Components|Layouts)|OfficeLayout|SiteLayout|AppContent|â|﻿" .agents/skills/project-workflow/SKILL.md .agents/skills/inertia-react/SKILL.md .agents/skills/laravel-activity-log/SKILL.md .agents/skills/laravel-architecture/SKILL.md .agents/skills/laravel-feature/SKILL.md .agents/skills/laravel-rbac-feature/SKILL.md .agents/skills/laravel-service-layer/SKILL.md .agents/skills/laravel-soft-deletes/SKILL.md .agents/skills/laravel-validation/SKILL.md .agents/skills/progress-tracking/SKILL.md .agents/skills/shadcn-datatable-server-side/SKILL.md .agents/skills/shadcn-ui/SKILL.md .agents/skills/theming-dynamic-color/SKILL.md
```

Expected: exit code 1 with no matches.

- [ ] **Step 7: Review every exact API claim against installed docs**

Use `.agents/skills/writing-laravel-rust-apps/scripts/docs-path.sh` to locate the installed documentation, then check each exact Rust API or command remaining in the migrated skills. Replace any unsupported claim with behavior-oriented guidance plus an explicit documentation check.

- [ ] **Step 8: Run repository checks appropriate to documentation-only changes**

Run:

```powershell
npm run types:check
npm run check
```

Expected: both commands exit 0. If an existing unrelated failure occurs, record the exact command and failure without claiming a clean repository.

- [ ] **Step 9: Perform a fresh whole-set code/skill review**

Review all thirteen files plus `AGENTS.md` and the documentation-folder contracts against the spec and its Review Focus. Critical or important findings must be fixed and revalidated; minor findings are recorded for the user.

- [ ] **Step 10: Record verified migration progress**

Prepend a factual entry to `docs/progress/PROGRESS.md` and create `docs/progress/features/skills-workflow.md` describing current scope, files, validations actually run, references used, limitations, and follow-ups. Do not claim a check passed unless its output was observed.
