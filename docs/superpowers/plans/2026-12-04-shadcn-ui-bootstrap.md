# shadcn/ui Bootstrap Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Bootstrap current shadcn/ui support in the existing Inertia React frontend and prove it by using the generated Button primitive on the Welcome page.

**Architecture:** Use the official shadcn CLI against the existing Vite project, then keep the generated configuration aligned with the repository's `resources/js` and `resources/css` layout. Add one repository-owned primitive and consume its variant helper from the existing semantic documentation anchor.

**Tech Stack:** React 19, TypeScript 5.9, Inertia v3, Vite Plus, Tailwind CSS v4, shadcn CLI 4.24, Lucide icons

**Spec:** `docs/superpowers/specs/2026-12-04-shadcn-ui-bootstrap-design.md`

## Global Constraints

- Preserve all pre-existing uncommitted migration changes.
- Keep generic primitives under `resources/js/components/ui` and utilities under `resources/js/lib`.
- Keep Tailwind v4 configuration in `resources/css/app.css`; do not add `tailwind.config.js`.
- Install only the bootstrap dependencies and Button primitive required by this integration.
- Do not commit or push unless the user requests it.
- Treat CLI-generated component/configuration code as the TDD exception approved with this plan; use the observed missing-file/dependency preflight as RED evidence and real build checks as GREEN evidence.

## Review Focus

- Vite must resolve `@/components/ui/button` at build time, not only in the TypeScript editor; Task 1 verifies runtime alias configuration and Task 2 runs the production build.
- The CLI must target `resources/css/app.css` and `resources/js`, not create a parallel `src/` frontend; Task 1 inspects generated paths.
- Existing Tailwind font tokens and source exclusions must survive generated theme changes; Task 1 reviews the CSS diff and runs formatting checks.
- The documentation anchor must retain link semantics and external-tab behavior; Task 2 uses `buttonVariants` on the existing `<a>` rather than rendering a button as a link.
- Existing user changes must remain untouched; each task checks the scoped Git diff before proceeding.

---

### Task 1: Bootstrap shadcn configuration

**Files:**
- Create: `components.json`
- Create: `resources/js/lib/utils.ts`
- Modify: `package.json`
- Modify: `package-lock.json`
- Modify: `resources/css/app.css`
- Modify: `vite.config.ts`

**Interfaces:**
- Consumes: existing `@/* -> ./resources/js/*` TypeScript alias and Tailwind entry point.
- Produces: CLI-compatible aliases, semantic color tokens, runtime `@` alias, and `cn` utility for generated primitives.

- [ ] **Step 1: Confirm the integration preflight is RED**

Run checks for `components.json`, `resources/js/lib/utils.ts`, `resources/js/components/ui`, and shadcn dependencies. Expected: all are absent, while the TypeScript alias and Tailwind v4 import already exist.

- [ ] **Step 2: Run the current official shadcn initializer for this existing project**

Use the Base Nova preset, CSS variables, neutral palette, Lucide icons, and no RTL. Keep generated paths rooted under `resources/js` and point the CSS entry at `resources/css/app.css`; adjust `components.json` if automatic detection selects a conventional `src/` path.

- [ ] **Step 3: Configure runtime alias resolution**

Add `resolve.alias['@']` in `vite.config.ts` using Node path utilities so it resolves to `resources/js`, matching `tsconfig.json`.

- [ ] **Step 4: Review generated CSS and dependency scope**

Preserve the existing `@source` exclusions and font tokens, confirm semantic theme variables exist, and ensure no component beyond bootstrap infrastructure was installed.

- [ ] **Step 5: Verify bootstrap configuration**

Run: `npm run types:check` and `npm run check`.
Expected: both exit 0 with no warnings or formatting changes required.

- [ ] **Step 6: Inspect the scoped diff**

Confirm only the six listed files plus generated bootstrap files changed in this task and all earlier uncommitted files remain intact.

### Task 2: Add and consume the Button primitive

**Files:**
- Create: `resources/js/components/ui/button.tsx`
- Modify: `resources/js/pages/Welcome.tsx`

**Interfaces:**
- Consumes: `cn` from `@/lib/utils` and semantic tokens from Task 1.
- Produces: `Button` and `buttonVariants`; the Welcome documentation anchor consumes `buttonVariants` while remaining an `<a>`.

- [ ] **Step 1: Confirm the component preflight is RED**

Run a file/import check for `@/components/ui/button`. Expected: the file and import do not exist.

- [ ] **Step 2: Add Button through the official CLI**

Run `npx shadcn@latest add button --yes`, then inspect the generated dependencies and source for alignment with the selected Base Nova preset.

- [ ] **Step 3: Exercise the primitive on Welcome**

Import `buttonVariants`, apply its outline/small classes to the existing external documentation anchor, preserve `href`, `target="_blank"`, and add `rel="noreferrer"`.

- [ ] **Step 4: Verify frontend behavior statically**

Run: `npm run types:check`, `npm run check`, and `npm run build`.
Expected: all commands exit 0; the production build resolves the alias and emits Welcome assets.

- [ ] **Step 5: Run the application regression suite**

Run: `cargo test`.
Expected: the existing welcome and API feature tests pass.

- [ ] **Step 6: Inspect the scoped diff**

Confirm the Welcome change retains anchor semantics and no unrelated product UI was generated.

### Task 3: Record verified integration state

**Files:**
- Modify: `docs/progress/PROGRESS.md`
- Create: `docs/progress/features/shadcn-ui.md`

**Interfaces:**
- Consumes: observed verification output from Tasks 1 and 2.
- Produces: current-state documentation for future shadcn-based features.

- [ ] **Step 1: Load and follow `progress-tracking`**

Record only files changed and verification output actually observed in this implementation.

- [ ] **Step 2: Add the newest global progress entry**

Document the bootstrap, Button integration proof, commands passed, official shadcn references consulted, and any remaining limitation.

- [ ] **Step 3: Create the shadcn current-state feature record**

Document configuration paths, installed primitive scope, theme/alias decisions, verification, and the rule that future primitives are added only when a feature needs them.

- [ ] **Step 4: Run final verification**

Run: `npm run types:check`, `npm run check`, `npm run build`, `cargo test`, and `git diff --check`.
Expected: every command exits 0.

- [ ] **Step 5: Review final status without committing**

List the new and modified files separately from the user's pre-existing migration changes and leave the working tree uncommitted.
