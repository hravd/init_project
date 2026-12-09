# apps/web — product / AI Studio edit zone

Read repo root `AGENTS.md`, `GEMINI.md`, `lock/STACK.lock.md`, `lock/RED_LINES.md`.

## Allowed here

- `app/` routes (App Router only)
- `src/components/`, `src/mocks/`, `src/lib/`
- `public/` assets

## Forbidden

- Replacing Next.js or leaving App Router
- Calling or scaffolding a real production API
- Editing `../../apps/api`, `../../deploy`, `../../scripts/deploy.sh`

When you add a page or field, update `../../packages/contracts` and `../../handoff/APPROVAL.md` as needed.
If you need an out-of-stack package, append to `../../lock/DEVIATIONS.yaml` with `status: proposed`.
