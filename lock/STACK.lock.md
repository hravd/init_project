# STACK.lock — mandatory technology lock

This template is locked. Product / frontend / Google AI Studio must stay inside this stack.

## Allowed (prototype phase)

| Layer | Technology | Notes |
| --- | --- | --- |
| UI | React 19 + Next.js App Router + TypeScript | Only under `apps/web` |
| Styling | CSS modules or global CSS in `apps/web` | Keep simple; no alternate UI framework |
| Prototype data | Local mocks under `apps/web/src/mocks` | No real backend calls required |
| Contracts | YAML registries under `packages/contracts` | Pages, fields, entities |
| Deviations | `lock/DEVIATIONS.yaml` only | Status starts as `proposed` |

## Locked for later (do not expand in prototype phase)

| Layer | Technology | Notes |
| --- | --- | --- |
| API | FastAPI (Python) under `apps/api` | Stub only; product team must not edit |
| Database | PostgreSQL | Built after UI approval by engineering |
| Runtime | Podman (rootless) + Quadlet | Not used in prototype phase |
| Edge | Central host Nginx reverse proxy | Future deploy only |
| Secrets | Vault-rendered env (never commit secrets) | Future deploy only |

## Explicitly forbidden replacements

- Vite-only SPA, Vue, Svelte, Angular, Remix, Pages Router as primary app
- Docker / Docker Compose / PM2 as the project runtime
- Binding apps on `0.0.0.0`
- Inventing production DB or deploy scripts that target a live server
- Committing `.env` with secrets, credentials, or tokens

Any exception must be registered in `lock/DEVIATIONS.yaml` before use.

## Enforcement in this repo

- Policy locks: `AGENTS.md`, `GEMINI.md`, `RED_LINES.md`
- Package allowlist: `lock/ALLOWED_WEB_PACKAGES.json`
- Structural gate before delivery: `bash scripts/check-handoff.sh`

These reduce risk and catch common breaks. They do **not** cryptographically force an external AI tool to obey; reviewers must still run the check and read `DEVIATIONS.yaml`.
