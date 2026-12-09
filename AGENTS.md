# AGENTS.md — Init Project template (mandatory)

Read first: `lock/STACK.lock.md`, `lock/RED_LINES.md`, `PROJECT.md`, `GEMINI.md`.

## Mission

This repo is a **client-approval UI prototype** template. Product/frontend (and Google AI Studio) build pages, visual flow, and fields inside the locked structure. Engineering later builds DB, API, architecture, and deploy after approval.

## Hard rules

1. **Edit zone:** `apps/web` (UI), `packages/contracts`, `handoff`, and append-only `lock/DEVIATIONS.yaml`.
2. **Do not edit:** `apps/api` (locked stub), `deploy/`, `scripts/deploy.sh`, lock policy files.
3. **Stack:** React + Next.js App Router + TypeScript. No framework swap.
4. **Data:** local mocks only in prototype phase. Do not invent a production API.
5. **Server:** `PROJECT.md` says `server: none`. Do not bind SSH, site id, or deploy targets.
6. **Deviations:** anything outside the lock → `lock/DEVIATIONS.yaml` with `status: proposed`.
7. **Before handoff:** sync `packages/contracts/*.registry.yaml` with real routes/fields; fill `handoff/APPROVAL.md`.
8. **Gate:** run `bash scripts/check-handoff.sh` and fix failures. Extra web packages must be allowlisted or listed in `lock/DEVIATIONS.yaml`.

## Local run

```bash
cd apps/web && npm install && npm run dev
```

Optional locked API stub (engineering/local smoke only):

```bash
cd apps/api && python -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt && uvicorn app.main:app --host 127.0.0.1 --port 8000
```

## Deploy

`scripts/deploy.sh` refuses by design until a server is bound by engineering.
