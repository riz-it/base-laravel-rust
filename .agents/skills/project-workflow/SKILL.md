---
name: project-workflow
description: Use when handling any request in this repository, including read-only questions, planning, implementation, review, and other repository work.
---

# Project Workflow

Use this coordination lifecycle for every user task. Domain skills remain authoritative for implementation details.

## Before Work

1. Classify the request as read-only or mutating and identify its feature or domain.
2. Read `docs/progress/PROGRESS.md` for recent project context.
3. If `docs/progress/features/<feature-slug>.md` exists for the domain, read it completely.
4. Discover files under `docs/references/` by filename and topic. Read every relevant selected reference completely before planning or implementation. Do not read unrelated references merely because they exist.
5. Load the applicable domain skills listed in `AGENTS.md`. For backend APIs, use `writing-laravel-rust-apps` and the version-matched installed documentation rather than guessing from Laravel PHP or another Rust framework.

Repository instructions and installed version-matched framework documentation take precedence when they conflict with a third-party reference. Still report a relevant conflict instead of silently ignoring the reference. Do not claim a reference was consulted unless it was actually read.

## Work and Verification

Perform only the requested work and verify it with commands appropriate to the changed area. Keep files under `docs/references/` read-only unless the user explicitly requests reference maintenance.

## After Work

- For a verified material repository change, load `progress-tracking` and record only facts observed in this task. Update the global newest-first log and the applicable feature current-state file when its scope or behavior changed.
- For a small material fix that does not change documented feature scope or behavior, a global progress entry is enough.
- For read-only analysis, questions, or unverified work, do not modify progress files.
