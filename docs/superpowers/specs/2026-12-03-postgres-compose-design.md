# PostgreSQL Compose Design

## Intent

Provide a development PostgreSQL service that can be started with Docker Compose and works with the project's existing `DATABASE_URL` without additional environment changes.

## Design

- Add a root `compose.yaml` containing one `postgres` service based on `postgres:17-alpine`.
- Create the `laravel` database for the existing `postgres` user.
- Bind PostgreSQL only to `127.0.0.1:5432`.
- Use trust authentication for this local-only development service so `postgres://postgres@127.0.0.1/laravel` works unchanged.
- Persist database data in a named volume and report readiness through `pg_isready`.
- Keep the application outside Compose so it continues to run through the project's normal Cargo command.

## Approaches Considered

- Local trust authentication: selected because it matches the existing environment and is restricted to localhost.
- Password authentication: safer for shared hosts, but requires changing the existing application environment.
- Compose the application and database together: unnecessary because the requested scope is only the database.

## Non-goals

- Production deployment configuration.
- Running the Rust application inside a container.
- Adding Redis or other infrastructure services.
