---
name: shadcn-datatable-server-side
description: Use when a database-backed Inertia page needs a scalable table with server-side pagination, search, filtering, or sorting and may use shadcn/ui with TanStack Table.
---

# Server-Side DataTable Contract

Use this pattern when the requested list can grow or requires server-controlled pagination, search, filters, or sorting. Inspect `package.json`, `components.json`, existing table components, and sibling pages first. Load `shadcn-ui` before deciding whether primitives or TanStack Table must be added; do not install them unless the feature authorizes that work.

## Backend Contract

Load `writing-laravel-rust-apps`, `validation-and-input`, `database-and-models`, and `auth-and-authorization`. Define a typed Rust query input for page, page size, search, filters, sort field, and direction.

- Represent sortable fields and directions with a whitelist or typed enumeration, then map them to typed model columns. Never interpolate a client string into SQL.
- Apply a reasonable default and maximum page size.
- Use deterministic ordering with a unique tie-breaker.
- Authorize the list and constrain every query to the caller’s permitted scope.
- Return explicit typed paginator props: current rows, page, page size, page count or last page, total count, and normalized filter/sort state.

Consult installed pagination and query documentation for the exact API. Do not invent a query method based on another framework.

## Frontend Contract

Place reusable table composition under `resources/js/components` and feature columns near the page in `resources/js/pages`. Type row data, filter state, and paginator props. Configure the table as server-controlled so it does not re-slice or re-sort the current page locally.

Send normalized state through Inertia navigation, preserve useful page state, reset to the first page when filters change, debounce free-text search, and handle loading and empty states. Use the repository’s actual URL or route convention rather than assuming a route helper.

Test query validation, sort whitelisting, authorization scope, page-size caps, deterministic pagination, and filter behavior. Run the relevant Rust tests plus `npm run types:check` and `npm run check`.
