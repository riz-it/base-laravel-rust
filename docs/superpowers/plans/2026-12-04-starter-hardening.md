# Starter Project Hardening Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Produce a documented, safe, dependency-clean Laravel for Rust starter baseline and commit it locally.

**Architecture:** Remove unsafe or specialized starter behavior rather than adding configuration branches. Keep direct tests at the observable database and rendered-HTML boundaries, then use the existing CI commands as the release gate.

**Tech Stack:** Laravel for Rust 0.1.4, PostgreSQL, Inertia v3, React 19, TypeScript, Tailwind CSS v4, shadcn/ui, Vite Plus, Vitest

**Spec:** `docs/superpowers/specs/2026-12-04-starter-hardening-design.md`

## Global Constraints

- Preserve and include the previously verified skill-migration and shadcn changes.
- Do not add product-domain features or predictable credentials.
- Remove WebGPU-specific code and dependencies completely.
- Commit locally only after all verification passes; do not push.

## Review Focus

- Default seeding must leave a fresh users table empty.
- Welcome must render useful static content without canvas, WGSL, or dynamic WebGPU imports.
- Removing `vgpu` must also remove its vulnerable transitive dependency from the production audit.
- README commands must match installed Laravel for Rust 0.1.4 and package scripts.
- CI must run every maintained test command and the final commit must leave a clean working tree.

---

### Task 1: Safe backend defaults

**Files:**
- Modify: `database/seeders/mod.rs`
- Modify: `src/app.rs`
- Modify: `src/http/middleware/mod.rs`
- Create: `tests/starter.rs`

- [ ] Write `default_seeder_creates_no_demo_accounts`, run it RED against the current predictable user, then make the default seeder a no-op.
- [ ] Remove `example_middleware` and its web-stack registration.
- [ ] Run the targeted test, full `cargo test`, `cargo fmt --check`, and `cargo clippy --all-targets -- -D warnings`.

### Task 2: Generic frontend and clean dependencies

**Files:**
- Modify: `resources/js/pages/Welcome.tsx`
- Create: `resources/js/pages/Welcome.test.tsx`
- Delete: `resources/js/welcome/terrain.ts`
- Delete: `resources/js/welcome/terrain.wgsl`
- Delete: `resources/images/sky.webp`
- Modify: `package.json`
- Modify: `package-lock.json`
- Modify: `vite.config.ts`
- Modify: `.github/workflows/ci.yml`

- [ ] Add a render test asserting starter copy and absence of `<canvas>`, then run it RED.
- [ ] Replace the WebGPU page with static shadcn-backed starter markup and run the test GREEN.
- [ ] Remove `vgpu`, `@vgpu/wgsl`, WGSL plugin configuration, files, and assets; add a direct Vitest dev dependency and frontend test script.
- [ ] Add the frontend test command to CI; run frontend test, typecheck, lint, build, and `npm audit --omit=dev`.

### Task 3: Starter onboarding documentation

**Files:**
- Replace: `README.md`

- [ ] Document prerequisites, setup, key generation, database startup/migration, development, verification, structure, shadcn workflow, environment security, and deployment boundaries using commands supported by installed documentation.
- [ ] Verify every named npm script and referenced repository path exists.

### Task 4: Progress, review, and baseline commit

**Files:**
- Modify: `docs/progress/PROGRESS.md`
- Create: `docs/progress/features/starter-project.md`
- Modify: `docs/progress/features/shadcn-ui.md`

- [ ] Record only observed final state and verification evidence.
- [ ] Run the complete Rust/frontend/audit/diff verification matrix.
- [ ] Obtain one fresh whole-change review and fix Critical/Important findings in one RED→GREEN pass.
- [ ] Stage all tracked and intended untracked files, inspect the staged diff, commit locally as the starter baseline, and verify `git status --short` is empty.
