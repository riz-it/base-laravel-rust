---
name: shadcn-ui
description: Use when a React TypeScript interface may reuse, add, or bootstrap shadcn/ui primitives, dialogs, forms, tables, buttons, menus, or other accessible components.
---

# Bootstrap-Aware shadcn/ui

Do not assume shadcn/ui is installed. Before deciding to reuse or bootstrap it, inspect all of:

1. `components.json`;
2. `package.json` dependencies;
3. `resources/js/components/ui`;
4. tokens and Tailwind CSS v4 setup in `resources/css/app.css`; and
5. the `@/*` alias in `tsconfig.json` and the build configuration.

This repository currently has no shadcn configuration or UI primitive directory, so recheck rather than relying on that snapshot.

## Existing Installation

When the repository already owns the required primitives, compose them and preserve local variants, accessibility, and styling conventions. Keep generic primitives in `resources/js/components/ui` and feature-specific behavior under an appropriate feature component path. Avoid wrappers that add only a new name.

## Bootstrap or Add Components

Bootstrap only when the requested feature authorizes the required dependency and configuration changes. Consult current official shadcn React and Tailwind CSS v4 guidance at implementation time, then add only the primitives the feature needs. Copied shadcn components become repository-owned code and should be reviewed like any other source.

Do not install dependencies, run a generator, or create placeholder primitives merely because this skill was loaded.

## Integration Rules

- Compose forms with Inertia facilities from `inertia-frontend`; server-side typed validation remains authoritative.
- Use semantic theme tokens rather than hardcoded brand colors, and preserve foreground/contrast pairs.
- Use accessible primitives for focus management, labels, keyboard behavior, and destructive confirmations.
- Reuse an existing loading and notification pattern when inspection finds one; do not introduce a second library by assumption.
- Keep business-specific components out of the generic `ui` directory.

Verify component typing, lint/format checks, and builds appropriate to the changed frontend scope.
