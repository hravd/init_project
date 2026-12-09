# RED_LINES — non-negotiable

## Continuity and integrity

1. Keep the monorepo layout. Do not flatten into a single ad-hoc app.
2. Keep Next.js **App Router** under `apps/web/app`.
3. Do not rewrite or replace `apps/api`, `deploy/`, or `scripts/deploy.sh` during prototype work.
4. Do not introduce a second frontend framework beside the locked Next app.

## Edit zones

### Allowed for product / AI Studio

- `apps/web/app/**`
- `apps/web/src/**` (components, mocks, lib used by UI)
- `apps/web/public/**`
- `packages/contracts/**`
- `handoff/**`
- `lock/DEVIATIONS.yaml` (append proposed items only)

### Forbidden for product / AI Studio

- `apps/api/**` (except reading the red README)
- `deploy/**`
- `scripts/deploy.sh`
- `lock/STACK.lock.md` and `lock/RED_LINES.md` (do not weaken)
- Any live server config, SSH, nginx, Vault, or database credentials

## Runtime and security

- Prototype runs locally with `next dev` (and optional locked API stub).
- Never bind public interfaces; future production bind is loopback only.
- Never add secrets to git.
- `scripts/deploy.sh` must remain a refuse stub until engineering binds a server.

## Handoff honesty

- Registries must match the screens that exist.
- Client approval state lives in `handoff/APPROVAL.md`.
- Out-of-stack needs go only into `lock/DEVIATIONS.yaml` with `status: proposed`.
