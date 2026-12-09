# apps/api — LOCKED for product / AI Studio

**Do not edit this tree during the prototype phase.**

This FastAPI stub exists so the future production shape is visible and consistent:

- FastAPI entrypoint
- loopback-oriented local smoke (`127.0.0.1`)
- `/health` only

Engineering expands routes, auth, and PostgreSQL **after** client-approved UI handoff.

Product teams must:

- keep building UI under `apps/web`
- register fields/entities in `packages/contracts`
- record out-of-stack needs in `lock/DEVIATIONS.yaml`
