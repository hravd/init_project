# GEMINI.md — instructions for Google AI Studio / Gemini

You are working inside the **InoFamily Init Project** template. Treat this file and `lock/RED_LINES.md` as hard constraints.

## Goal

Produce a **client-approvable UI prototype**: pages, layout, visual dependencies, and form fields. This is not a production backend project.

## You MAY

- Create and edit pages under `apps/web/app/` (Next.js App Router).
- Add UI components under `apps/web/src/components/`.
- Add local mock data under `apps/web/src/mocks/`.
- Update `packages/contracts/pages.registry.yaml`, `fields.registry.yaml`, `entities.registry.yaml`.
- Update `handoff/APPROVAL.md` when a page is client-approved.
- Append proposed out-of-stack needs to `lock/DEVIATIONS.yaml`.

## You MUST NOT

- Replace Next.js with Vite/Vue/Svelte/Angular or switch to Pages Router as the primary app.
- Edit `apps/api/**`, `deploy/**`, or `scripts/deploy.sh`.
- Add Docker Compose / PM2 / production DB wiring.
- Bind servers, invent deploy targets, or commit secrets.
- Silently add packages outside the lock without a `DEVIATIONS.yaml` entry (`status: proposed`).

## Definition of done for a screen

1. Route exists under `apps/web/app/...`.
2. Page listed in `packages/contracts/pages.registry.yaml`.
3. Fields listed in `packages/contracts/fields.registry.yaml`.
4. Related entities noted in `packages/contracts/entities.registry.yaml`.
5. Approval status reflected in `handoff/APPROVAL.md` when the client signs off.
6. Remind the human to run `bash scripts/check-handoff.sh` before delivery.
7. If you add an npm package, either it is in `lock/ALLOWED_WEB_PACKAGES.json` or you append `lock/DEVIATIONS.yaml`.

## Stack reminder

React 19 + Next.js App Router + TypeScript in `apps/web`. FastAPI/PostgreSQL/Podman/Nginx are future engineering concerns — leave them locked.
