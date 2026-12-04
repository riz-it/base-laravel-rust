# Laravel for Rust Starter

A full-stack starter for Laravel for Rust with PostgreSQL, Inertia v3, React 19, TypeScript, Tailwind CSS v4, shadcn/ui, and Vite Plus.

The repository ships with safe defaults: the default seeder creates no accounts, local secrets stay in `.env`, CI verifies both Rust and frontend code, and only the shadcn Button primitive is installed until a feature needs more.

## Requirements

- Rust 1.99 or newer
- Node.js 22.18+, 24.11+, or 26+
- npm
- PostgreSQL 17+, or Docker Desktop with Compose
- Optional: the Laravel CLI for Rust available as `laravel`

Confirm the optional CLI is the Rust version:

```shell
laravel --version
```

Its output should start with `Laravel CLI`. Every Laravel CLI command below can instead be run through the application with `cargo run -- <command>`.

## Initial Setup

Install frontend dependencies:

```shell
npm ci
```

Create `.env` from `.env.example` and generate a local application key:

```shell
laravel key:generate
```

Start PostgreSQL:

```shell
docker compose up -d
```

Run the database migrations:

```shell
laravel migrate
```

The default seeder is intentionally empty. Add explicit, idempotent reference-data seeders as product requirements emerge; create test records inside tests with model factories.

## Development

Start the Rust server, queue worker, and Vite development server together:

```shell
npm run dev
```

The application uses `http://localhost:8000` by default. The health endpoint is available at `/up`.

Individual development processes are also available:

```shell
npm run dev:server
npm run dev:queue
npm run dev:vite
```

Stop the local database with:

```shell
docker compose down
```

The named PostgreSQL volume is retained. Use `docker compose down --volumes` only when you intentionally want to delete local database data.

## Verification

Run the same checks used by CI before committing:

```shell
cargo fmt -- --check
cargo clippy --all-targets -- -D warnings
cargo test
npm run test:frontend
npm run types:check
npm run check
npm run build
npm audit --omit=dev
```

The Rust tests use isolated database copies and require PostgreSQL to be reachable through `DATABASE_URL`.

## Frontend and shadcn/ui

- Inertia pages: `resources/js/pages/`
- Feature components: `resources/js/components/`
- Generic shadcn primitives: `resources/js/components/ui/`
- Shared frontend utilities: `resources/js/lib/`
- Tailwind and semantic theme tokens: `resources/css/app.css`
- shadcn CLI configuration: `components.json`

Add only components required by a feature:

```shell
npx shadcn@latest add card
```

Generated primitives are repository-owned code. Run the frontend verification commands after adding or updating one.

## Backend Structure

- `src/app.rs` — application configuration, routing, auth, middleware, and migrations
- `src/routes/` — web, API, and channel routes
- `src/http/handlers/` — resource-oriented request handlers
- `src/http/middleware/` — reusable application middleware
- `src/models/` — models, policies, and factories
- `src/config/` — typed application configuration
- `src/events/` and `src/listeners/` — application events and listeners
- `src/console/` — commands and scheduled work
- `database/migrations/` — forward-only database migrations
- `database/seeders/` — explicit reference or development data
- `tests/` — Rust feature tests and frontend render tests

Before using a Laravel for Rust API, consult the Markdown documentation bundled with the installed `laravel-rust` crate. The project skills under `.agents/skills/` describe the expected workflow and code organization.

## Environment and Security

- Never commit `.env`; only `.env.example` belongs in Git.
- Generate a unique `APP_KEY` for every environment.
- Set `APP_DEBUG=false` in production.
- Replace local log/discard drivers with production services deliberately.
- Do not add predictable production credentials to seeders.
- Review `npm audit --omit=dev`, Rust dependencies, and lockfile changes before release.

## Production Boundary

This starter provides application code and CI, not a vendor-specific deployment. A production deployment must provide:

- PostgreSQL and any enabled Redis/SQS services
- environment secrets and a unique `APP_KEY`
- a release Rust build (`cargo build --release`)
- the release binary deployed together with `public/`, `resources/views/`, and a writable `storage/` directory
- the process started from that deployment directory, or `APP_BASE_PATH` set to it
- `./laravel-rust-app migrate --force` run once per deployment, not concurrently on every replica
- frontend assets built with `npm run build` and shipped under `public/`
- managed server and queue-worker processes
- TLS, backups, logging, monitoring, and rollback procedures

Add a Dockerfile or platform manifest only after choosing the target hosting environment.

## License

This project is available under the [MIT License](LICENSE.md).
