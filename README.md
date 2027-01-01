# Z-DAY: THE SURVIVAL AUDIT

Mobile-first, gamified market research for BADANG PERFORMANCE. This repository
contains the Milestone 1 architecture skeleton; survey flows and production
submission features are intentionally not implemented yet.

## Architecture Overview

- **Frontend:** React, TypeScript, Vite, and Tailwind CSS.
- **Edge functions:** Cloudflare Pages Functions in `functions/`.
- **Database:** Cloudflare D1, with SQL migrations in `migrations/`.
- **Validation and planned UI tooling:** Zod, Framer Motion, and Lucide.
- **Testing:** Vitest, React Testing Library, and jsdom.

Frontend DOM types and Cloudflare Workers types are checked separately. The
root TypeScript project references the Vite app and config projects, while
`functions/tsconfig.json` uses Workers types only.

## Local Installation & Development

Requirements: a current Node.js LTS release and npm.

```sh
npm install
npm run dev
```

Vite serves the frontend locally. Build output is written to `dist/`.

## Environment Variables & Secrets

Copy `.dev.vars.example` to `.dev.vars` for local Wrangler use and replace the
placeholder values with local-only values. `.dev.vars` is ignored by Git.

The Pages Function environment expects `ADMIN_EXPORT_TOKEN`,
`TURNSTILE_SECRET_KEY`, and `IP_HASH_SALT`. Do not commit real credentials,
production secrets, or Cloudflare account/database identifiers.

## Database Setup & Local D1 Migrations

The Wrangler D1 binding is named `DB`, and its local database name is
`zday-db`.

```sh
npm run db:migrate:local
npm run cf:dev
```

To connect a production D1 database, replace the Wrangler configuration's
database ID with the actual ID in your deployment environment before
deployment. The checked-in ID is only a placeholder.

## Survey Data Schema

`survey_responses` and `panel_opt_ins` are strictly decoupled tables. There is
no foreign key or shared identifier between anonymous survey responses and
optional panel-contact details. Optional survey branches use nullable columns;
questions in an unselected branch should remain `NULL`, not an empty string or
a fabricated answer. Indexes support submission-time and selected survey
dimension lookups.

## Testing Instructions

```sh
npm run typecheck
npm run lint
npm run test:run
npm run build
```

Use `npm test` for Vitest watch mode.

## Cloudflare Pages + D1 Deployment

Build the frontend with `npm run build`, configure the Pages project to use
`dist/` as its build output, and apply the D1 migration to the intended
database. Configure the `DB` binding and required secrets in the Cloudflare
Pages project settings. Do not commit real IDs or secret values.

The health endpoint is available at `/api/health`; it returns a successful
response only when it can run a lightweight query against D1.

## Data Export

Data export is reserved for Milestone 8. No export endpoint or workflow is
implemented in this milestone.

## Updating Survey Questions

Survey questions and their behavior are reserved for Milestone 4. Keep this
schema skeleton in sync with approved future question and branching
specifications when that milestone begins.

## Verification

Before considering this milestone complete, run:

```sh
npm run typecheck
npm run lint
npm run test:run
npm run build
npm run db:migrate:local
```

