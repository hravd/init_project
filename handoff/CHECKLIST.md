# Handoff checklist (product → engineering)

Before delivery:

- [ ] `bash scripts/check-handoff.sh` passes
- [ ] All client-approved screens exist under `apps/web/app/`
- [ ] `packages/contracts/pages.registry.yaml` matches real routes
- [ ] `packages/contracts/fields.registry.yaml` matches visible fields
- [ ] `packages/contracts/entities.registry.yaml` lists implied entities
- [ ] `handoff/APPROVAL.md` shows approval state per page
- [ ] Out-of-stack needs are only in `lock/DEVIATIONS.yaml` (`status: proposed`)
- [ ] Extra npm packages (if any) are either allowlisted or listed in `DEVIATIONS.yaml`
- [ ] No `node_modules`, `.next`, `.venv`, or secrets in the delivery archive
- [ ] `apps/api`, `deploy/`, and `scripts/deploy.sh` were not rewritten by product
- [ ] `PROJECT.md` still shows `server: none` unless engineering changed it later

Engineering receives this package and then owns DB, API expansion, and deploy target choice.
