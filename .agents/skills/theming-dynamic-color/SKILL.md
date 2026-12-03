---
name: theming-dynamic-color
description: Use when implementing semantic UI color tokens, branding settings, or an optional persisted runtime primary-color theme for the Inertia React application.
---

# Semantic and Runtime Color Theming

Separate ordinary semantic styling from a persisted runtime theme feature. Inspect `resources/css/app.css`, existing variables, dark-mode behavior, shadcn bootstrap state, layouts, shared Inertia props, and current settings models before choosing a design. This repository currently does not define shadcn color tokens, so do not claim they already exist.

## Semantic Styling

When tokens exist, use semantic primary, foreground, muted, destructive, border, and focus tokens instead of hardcoded brand colors. Preserve contrast pairs and do not use a branding change as a reason to redesign layout or component structure. Load `shadcn-ui` if the feature introduces its token system.

Ordinary component work does not require a settings table or runtime color picker.

## Optional Persisted Runtime Theme

When runtime theming is explicitly requested:

1. Inspect `Cargo.toml` and `package.json` for installed backend and frontend support, then use `writing-laravel-rust-apps`, `database-and-models`, `validation-and-input`, and `inertia-frontend` to check version-matched documentation for the exact Rust model, migration, input, and shared-prop APIs.
2. Decide whether the setting is global or per-user from the product requirement and existing schema.
3. Validate a bounded safe representation, such as a curated token identifier or rigorously parsed color value; reject arbitrary CSS fragments.
4. Derive or store a compatible foreground token and verify contrast for supported themes.
5. Share typed theme props through the established Inertia middleware and apply CSS variables at one stable root.
6. Keep the initial SSR and client values identical to avoid hydration changes.

Authorize settings mutations independently from UI visibility. Test persistence, invalid values, authorization, shared prop typing, stable root application, and contrast-related invariants. Run relevant Rust tests plus frontend type, check, and build commands.
