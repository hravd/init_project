# Client approval log

Record page-by-page client sign-off here. Keep paths aligned with `packages/contracts/pages.registry.yaml`.

| page_id | path | client | date | result | notes |
| --- | --- | --- | --- | --- | --- |
| page_home | `/` | — | — | pending | Sample entry page |
| page_sample_contact | `/sample/contact` | — | — | pending | Sample form page |

## Result values

- `pending` — not shown to client yet
- `changes_requested` — client asked for edits
- `approved` — visual + fields accepted for this page
- `deferred` — postponed by product

When a page becomes `approved`, also set `status: client_approved` in `pages.registry.yaml`.
