---
name: laravel-validation
description: Use when Laravel for Rust code needs HTTP validation, typed bodies, query parameters, partial updates, authorization hooks, or validated input handling.
---

# Laravel for Rust Validation Router

Load `validation-and-input` and follow it as the canonical project guidance. Before using an exact API or rule, locate the installed framework documentation through `writing-laravel-rust-apps` and read `validation.md` plus `requests.md`.

Use:

- `#[laravel::input]` with Laravel’s `Valid<T>` for request bodies;
- `#[laravel::query]` with `Query<T>` for query strings;
- `Sometimes<T>` when omission means “keep the current value” and a submitted value must be non-null; use `Sometimes<Option<T>>` when omission keeps the value but an explicit null clears it;
- the documented validation authorization declaration or hook for every request-validated input; and
- typed validated values when calling a cohesive domain operation.

Keep one-off input types close to their resource handler and move only genuinely shared custom rules to the project’s existing rule module. Do not duplicate the framework rule catalog here or infer behavior from another framework.
