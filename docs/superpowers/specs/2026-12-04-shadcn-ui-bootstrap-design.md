# shadcn/ui Bootstrap Design

## Intent

Integrate shadcn/ui into the existing Laravel for Rust Inertia React frontend so future features can add accessible, repository-owned UI primitives through the official CLI.

## Goals

- Configure shadcn/ui for the existing Vite, React 19, TypeScript, and Tailwind CSS v4 stack.
- Use CSS-variable semantic theme tokens with a neutral base and Lucide icons.
- Configure the `@` alias for both TypeScript and Vite runtime resolution.
- Add only the Button primitive and render it on the Welcome page as a compiled integration proof.
- Preserve the existing Welcome page behavior and visual character.

## Non-goals

- Installing the full shadcn component catalog.
- Adding product-specific layouts, forms, authentication screens, dark-mode controls, or a new brand system.
- Changing Laravel for Rust backend behavior.

## Constraints

- Follow current official shadcn guidance for an existing Vite project.
- Keep generic primitives under `resources/js/components/ui` and shared utilities under `resources/js/lib`.
- Keep Tailwind v4 configuration in `resources/css/app.css`; do not introduce a Tailwind v3 config file.
- Preserve the user's existing uncommitted migration changes.

## Approaches

1. Official CLI bootstrap with one Button primitive — selected because it produces current, CLI-compatible configuration while keeping the initial footprint small.
2. Manual bootstrap — rejected because it duplicates generator behavior and is more likely to drift from current registry conventions.
3. Install the entire component catalog — rejected because most components have no current product requirement.

## Design

Run the current shadcn CLI against the existing project using non-interactive choices where supported. The resulting configuration will use the repository's `resources/js` and `resources/css` paths, CSS variables, a neutral base palette, and Lucide icons. Add the Button primitive, then replace the Welcome page's external documentation link styling with `buttonVariants` on the semantic anchor so the primitive is exercised without changing navigation semantics.

Verification will cover the expected generated files and dependencies, TypeScript resolution, repository formatting/linting, the production frontend build, and the existing Rust test suite.
