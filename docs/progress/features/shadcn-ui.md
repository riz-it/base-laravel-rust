# Feature: shadcn/ui Foundation

## Status

Implemented and verified on 2026-12-04.

## Scope

- shadcn/ui CLI configuration for the existing React 19, TypeScript, Vite Plus, and Tailwind CSS v4 frontend.
- Base Nova component style with a neutral CSS-variable palette, Lucide icon configuration, and light/dark semantic tokens.
- Runtime and TypeScript `@` aliases resolve to `resources/js`.
- Only the Button primitive is installed; future components remain feature-driven.

## Backend

No backend behavior changed. The existing Welcome and API routes remain covered by their feature tests.

## Frontend

- `components.json` configures registry paths under `resources/js` and the CSS entry at `resources/css/app.css`.
- `resources/js/lib/utils.ts` exposes the shared `cn` helper.
- `resources/js/components/ui/button.tsx` owns the generated Button primitive and `buttonVariants`.
- `resources/css/app.css` defines shadcn semantic colors and radii while preserving the project's Instrument font tokens and Tailwind source exclusions.
- `vite.config.ts` supplies the runtime `@` alias matching `tsconfig.json`.
- `resources/js/pages/Welcome.tsx` uses the default/large Button variant on its external documentation anchor.

## Verification

- `npm run types:check` — passed.
- `npm run check` — passed.
- `npm run build` — passed and emitted the Welcome production asset.
- `npm run test:frontend` — passed with 1 render test.
- `cargo test` — passed with 3 feature tests.

## References

- `docs/superpowers/specs/2026-12-04-shadcn-ui-bootstrap-design.md`
- Official shadcn Vite installation, components.json, manual installation, Button, and Tailwind CSS v4 documentation consulted on 2026-12-04.

## Known Limitations and Follow-ups

- Only Button is installed intentionally; add other primitives when a feature requires them.
- The generated Button's state-dependent `className` callback is not preserved through CVA; adapt its merge path before relying on Base UI state callback styling.

## Changelog

- 2026-12-04 — Bootstrapped shadcn/ui and integrated the Button variant into the Welcome page.
- 2026-12-04 — Replaced the WebGPU demo with a static starter page and added its frontend render test.
