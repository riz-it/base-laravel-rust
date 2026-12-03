# PostgreSQL Compose Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Add a directly runnable local PostgreSQL Docker Compose service compatible with the project's existing database URL.

**Architecture:** A single PostgreSQL container exposes port 5432 only on localhost, persists its data in a named volume, and uses a readiness healthcheck. Local trust authentication preserves the current passwordless development URL.

**Tech Stack:** Docker Compose, PostgreSQL 17 Alpine

**Spec:** `docs/superpowers/specs/2026-12-03-postgres-compose-design.md`

## Global Constraints

- Preserve `DATABASE_URL=postgres://postgres@127.0.0.1/laravel`.
- Treat this Compose configuration as local development infrastructure, not production configuration.
- Do not containerize the Rust application.

## Review Focus

- Port exposure must be restricted to `127.0.0.1`.
- Database state must survive container recreation.
- The healthcheck must target the configured user and database.
- Compose interpolation must resolve without requiring new environment variables.
- The file must pass `docker compose config` validation.

---

### Task 1: PostgreSQL Compose service

**Files:**
- Create: `compose.yaml`

**Interfaces:**
- Consumes: the existing application connection URL `postgres://postgres@127.0.0.1/laravel`
- Produces: a healthy PostgreSQL service reachable at `127.0.0.1:5432`

- [x] **Step 1: Create the Compose configuration**

Define the `postgres` service with `postgres:17-alpine`, database `laravel`, trust authentication, localhost-only port binding, named data volume, and a TCP `pg_isready` healthcheck.

- [x] **Step 2: Validate the resolved Compose model**

Run: `docker compose config`

Expected: exit code 0 with one `postgres` service and one named volume.

- [x] **Step 3: Confirm the application configuration remains compatible**

Run: `rg -n "^DB_CONNECTION=|^DATABASE_URL=" .env .env.example`

Expected: both environments select PostgreSQL, and their URLs point to `postgres@127.0.0.1/laravel`.
