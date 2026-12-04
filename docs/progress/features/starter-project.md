# Feature: Starter Project Foundation

## Status

Hardened and verified on 2026-12-04.

## Scope

- Safe clone-to-running Laravel for Rust starter defaults.
- PostgreSQL development through Docker Compose.
- Rust and frontend verification in CI.
- Project-specific onboarding, architecture, security, and deployment-boundary documentation.
- No product-domain behavior, predictable demo credentials, or hosting-specific deployment configuration.

## Backend

- `database/seeders/mod.rs` keeps the default seeder registered but inserts no accounts or product data.
- `src/app.rs` registers only the real Inertia middleware on web routes.
- `tests/starter.rs` proves the default seeder leaves the users table empty.
- Existing health, Welcome, and API version routes remain available.

## Frontend

- `resources/js/pages/Welcome.tsx` renders a static starter page using semantic shadcn theme tokens.
- WebGPU terrain code, WGSL tooling, and the sky asset were removed.
- `tests/frontend/Welcome.test.tsx` verifies starter copy and absence of canvas output.
- `package.json` exposes `npm run test:frontend`, and CI runs it.

## Verification

- `cargo test` — passed with 3 tests.
- `cargo fmt -- --check` — passed.
- `cargo clippy --all-targets -- -D warnings` — passed.
- `npm run test:frontend` — passed with 1 test.
- `npm run types:check` — passed.
- `npm run check` — passed.
- `npm run build` — passed without test or WebGPU chunks.
- `npm audit --omit=dev` — passed with 0 vulnerabilities.

## References

- `docs/superpowers/specs/2026-12-04-starter-hardening-design.md`
- Installed `laravel-rust 0.1.4` installation, encryption, seeding, and testing documentation.

## Known Limitations and Follow-ups

- Add a Dockerfile or platform manifest only after selecting the deployment target.
- Add authentication and product-domain features as separate vertical slices.

## Changelog

- 2026-12-04 — Removed unsafe/specialized starter examples, documented onboarding, added frontend coverage, and cleared the production dependency audit.
