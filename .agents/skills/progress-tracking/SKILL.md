---
name: progress-tracking
description: Use when a verified material repository change needs a progress record or changes a feature's documented current scope or behavior.
---

# Progress Tracking

Progress records describe work that actually happened and evidence actually observed. Do not update them for read-only questions, analysis, planning, or unverified changes.

## Files

- `docs/progress/PROGRESS.md` is a concise newest-first log of verified material changes.
- `docs/progress/features/<feature-slug>.md` describes the current truth of one feature. Update the existing file rather than creating a new file per task.

A small material fix needs only the global log when it does not change the feature’s documented scope or behavior.

## Before Writing

Confirm the current date, material scope, key files actually changed, and fresh verification output. Read the existing global and applicable feature records so the new entry does not duplicate or contradict them. List a reference only when it was actually read during the task.

## Global Entry

Prepend an entry below the stable heading using this shape:

```markdown
## YYYY-MM-DD — Short change title

- Status: Implemented | Partial | Blocked
- Summary: One factual paragraph describing the observable change.
- Key files: `src/http/handlers/posts.rs`, `resources/js/pages/posts/index.tsx`
- Verification: `cargo test posts` — passed; `npm run types:check` — passed
- References: `docs/references/example.md`, or none
- Limitations: Exact known limitation, or none
- Follow-ups: Concrete remaining work, or none
```

Never say a command passed unless its output was observed in the current task. When verification is blocked or fails, record the exact command, failure, and resulting limitation instead of describing the repository as clean.

## Feature Current-State File

Create or update a feature file only when scope or behavior materially changes. Keep it concise and current:

```markdown
# Feature: Posts

## Status
Current implementation status and last verified date.

## Scope
Supported behavior and explicit boundaries.

## Backend
Relevant routes, Rust handlers, models, migrations, policies, jobs, or domain operations.

## Frontend
Relevant files under `resources/js/pages`, `resources/js/components`, or `resources/js/layouts`.

## Verification
Commands actually run and their observed results.

## References
Project reference files actually consulted, or none.

## Known Limitations and Follow-ups
Current constraints and next work.

## Changelog
- YYYY-MM-DD — Concise factual change.
```

Use actual repository paths and commands such as `cargo test`, `cargo clippy --all-targets`, `cargo fmt --check`, `npm run types:check`, `npm run check`, and `npm run build`. Do not fabricate historical entries, inferred test coverage, file lists, references, or success states.
