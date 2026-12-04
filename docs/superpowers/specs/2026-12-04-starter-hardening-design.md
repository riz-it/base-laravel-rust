# Starter Project Hardening Design

## Intent

Turn the current application into a clean, reusable Laravel for Rust starter with safe defaults, actionable onboarding documentation, no inert example middleware, and no specialized WebGPU dependency risk.

## Goals

- Replace the framework-generic README with project-specific setup, development, verification, architecture, shadcn, and deployment guidance.
- Make the default database seeder safe by creating no predictable demo account.
- Remove the no-op example middleware and its registration.
- Remove the WebGPU welcome demo, `vgpu`, WGSL tooling, and related assets; retain a small static Inertia/shadcn welcome page.
- Verify Rust, frontend, audit, and CI-facing commands, then commit the complete existing working tree as a clean baseline without pushing.

## Non-goals

- Add authentication screens, product-domain features, or production hosting configuration.
- Add a demo account controlled by an environment flag.
- Install a broad shadcn component catalog.

## Approaches

1. Remove the specialized demo and unsafe examples — selected because a generic starter should minimize dependencies and surprising side effects.
2. Upgrade or patch `vgpu` — rejected because the dependency exists only for the decorative starter demo and its available audit fix is breaking.
3. Keep a conditional demo user — rejected because a no-op default seeder is safer and product-specific fixtures can be added explicitly later.

## Design

The default seeder remains registered but returns successfully without inserting records. A database test proves it leaves `users` empty. The web stack keeps only Inertia middleware. The Welcome page becomes static React markup using the existing logo and shadcn Button variant, and a frontend render test proves no canvas/WebGPU output remains.

The README becomes the operator-facing entry point with prerequisites, one-time setup, daily commands, verification, project layout, shadcn usage, environment/security notes, and deployment boundaries. CI runs the frontend render test in addition to typecheck, lint, and build. Once all checks—including a production dependency audit—pass, all current changes are committed locally as the starter baseline.
