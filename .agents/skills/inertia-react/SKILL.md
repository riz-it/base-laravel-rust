---
name: inertia-react
description: Use when composing Inertia v3 React TypeScript pages, forms, layouts, navigation, shared props, and reusable frontend components in this repository.
---

# Inertia React Composition

Load `inertia-frontend` for the canonical Inertia v3, server integration, Tailwind CSS v4, and verification guidance. Inspect existing entry points, sibling pages, layouts, components, and shared types before choosing a structure; do not assume a starter kit, navigation shell, route helper, or notification library.

## File Placement

- Pages: `resources/js/pages`
- Reusable components: `resources/js/components`
- Layouts: `resources/js/layouts`
- Shared types: `resources/js/types`

Keep a page-specific type or small component beside its page until reuse earns a shared location. Match the page name rendered by the Rust handler and type every prop to the actual server payload.

## Composition

Pages coordinate server props, navigation, and local presentation state. Extract components or hooks when they clarify meaningful behavior or are reused, not merely to shorten a file. Choose modal versus dedicated-page forms from the feature’s complexity and navigation needs after inspecting existing patterns.

Use Inertia navigation and form facilities described by `inertia-frontend`. Keep server validation as the source of truth, render its typed errors, expose processing state, and preserve relevant list state after mutations. Frontend permission checks may hide controls but never replace server authorization.

## Data and Rendering Safety

- Request only the props the page needs and avoid serializing secrets or unrelated relationships.
- Handle optional, deferred, or live props explicitly.
- Keep the first server and client render identical when SSR is enabled; initialize browser-only state after hydration.
- Preserve sibling accessibility, responsive behavior, and semantic styling rather than importing assumptions from another application.

Load `shadcn-ui` only when the requested interface uses or needs those primitives. Verify with `npm run types:check`, `npm run check`, and the relevant build command when the scope warrants it.
