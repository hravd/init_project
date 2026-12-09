#!/usr/bin/env bash
# Local gate for prototype handoff integrity. Does not prove AI obeyed instructions;
# it catches common structural / stack / secret / registry failures before delivery.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
WEB_PKG="${ROOT}/apps/web/package.json"
ALLOW="${ROOT}/lock/ALLOWED_WEB_PACKAGES.json"
FAIL=0

say() { printf '%s\n' "$*"; }
ok() { printf 'OK  %s\n' "$*"; }
bad() { printf 'FAIL %s\n' "$*" >&2; FAIL=1; }

need_file() {
  local p="$1"
  if [[ -f "$p" ]]; then
    ok "present: ${p#"$ROOT"/}"
  else
    bad "missing: ${p#"$ROOT"/}"
  fi
}

say "== init_project handoff check =="

need_file "${ROOT}/PROJECT.md"
need_file "${ROOT}/AGENTS.md"
need_file "${ROOT}/GEMINI.md"
need_file "${ROOT}/lock/STACK.lock.md"
need_file "${ROOT}/lock/RED_LINES.md"
need_file "${ROOT}/lock/DEVIATIONS.yaml"
need_file "${ROOT}/lock/ALLOWED_WEB_PACKAGES.json"
need_file "${ROOT}/packages/contracts/pages.registry.yaml"
need_file "${ROOT}/packages/contracts/fields.registry.yaml"
need_file "${ROOT}/packages/contracts/entities.registry.yaml"
need_file "${ROOT}/handoff/APPROVAL.md"
need_file "${ROOT}/handoff/CHECKLIST.md"
need_file "${ROOT}/apps/api/app/main.py"
need_file "${ROOT}/apps/web/app/page.tsx"
need_file "${WEB_PKG}"

if grep -q 'server: none\|`server: none`\|\*\*Server:\*\* `none`' "${ROOT}/PROJECT.md"; then
  ok "PROJECT.md server is none"
else
  bad "PROJECT.md must keep server: none in prototype template"
fi

if [[ -x "${ROOT}/scripts/deploy.sh" ]] || [[ -f "${ROOT}/scripts/deploy.sh" ]]; then
  set +e
  out="$(bash "${ROOT}/scripts/deploy.sh" 2>&1)"
  code=$?
  set -e
  if [[ "$code" -eq 2 ]] && grep -qi 'REFUSED' <<<"$out"; then
    ok "scripts/deploy.sh refuses (exit 2)"
  else
    bad "scripts/deploy.sh must refuse with exit 2 while unbound (got exit ${code})"
  fi
else
  bad "scripts/deploy.sh missing"
fi

if grep -q '@app.get("/health")' "${ROOT}/apps/api/app/main.py" \
  && ! grep -E '@app\.(get|post|put|patch|delete)\("/(?!health)' "${ROOT}/apps/api/app/main.py" >/dev/null 2>&1; then
  # simpler check: only allow /health route decorator in stub
  route_count="$(grep -cE '@app\.(get|post|put|patch|delete)\(' "${ROOT}/apps/api/app/main.py" || true)"
  if [[ "$route_count" -eq 1 ]] && grep -q '@app.get("/health")' "${ROOT}/apps/api/app/main.py"; then
    ok "apps/api remains health-only stub"
  else
    bad "apps/api must stay health-only in prototype phase (found ${route_count} routes)"
  fi
else
  bad "apps/api/app/main.py health stub check failed"
fi

if [[ -d "${ROOT}/apps/web/app" ]] && [[ ! -d "${ROOT}/apps/web/pages" ]]; then
  ok "App Router present; no pages/ router directory"
else
  bad "expected apps/web/app (App Router) and no apps/web/pages"
fi

# Forbidden runtime markers in product-editable zones
if grep -RInE 'docker-compose|pm2|0\.0\.0\.0' \
  "${ROOT}/apps/web" "${ROOT}/packages/contracts" "${ROOT}/handoff" \
  --exclude-dir=node_modules --exclude-dir=.next 2>/dev/null \
  | grep -v 'check-handoff' >/dev/null; then
  bad "forbidden markers (docker-compose|pm2|0.0.0.0) found under web/contracts/handoff"
else
  ok "no forbidden runtime markers in product zones"
fi

# Secret-ish files should not be delivered
while IFS= read -r -d '' f; do
  bad "secret-like file present: ${f#"$ROOT"/}"
done < <(find "${ROOT}" \( -name '.env' -o -name '.env.*' -o -name '*.pem' -o -name 'id_rsa' \) \
  ! -name '.env.example' -print0 2>/dev/null)

# Package allowlist
if command -v python3 >/dev/null 2>&1; then
  python3 - "$WEB_PKG" "$ALLOW" <<'PY' || FAIL=1
import json, sys
pkg_path, allow_path = sys.argv[1], sys.argv[2]
pkg = json.load(open(pkg_path))
allow = json.load(open(allow_path))
fail = False
for section in ("dependencies", "devDependencies"):
    present = set((pkg.get(section) or {}).keys())
    allowed = set(allow.get(section) or [])
    extra = sorted(present - allowed)
    if extra:
        fail = True
        print(f"FAIL {section} not in allowlist: {', '.join(extra)}", file=sys.stderr)
        print("     register in lock/DEVIATIONS.yaml or remove", file=sys.stderr)
    else:
        print(f"OK  {section} within allowlist")
# require pinned core stack
deps = pkg.get("dependencies") or {}
for req in ("next", "react", "react-dom"):
    if req not in deps:
        fail = True
        print(f"FAIL missing required dependency: {req}", file=sys.stderr)
sys.exit(1 if fail else 0)
PY
else
  bad "python3 required for package allowlist check"
fi

# Registries non-empty keys
for reg in pages fields entities; do
  f="${ROOT}/packages/contracts/${reg}.registry.yaml"
  if grep -qE "^${reg}:" "$f" || grep -qE "^  - id:" "$f"; then
    ok "registry has entries hint: packages/contracts/${reg}.registry.yaml"
  else
    bad "registry looks empty/broken: packages/contracts/${reg}.registry.yaml"
  fi
done

if [[ "$FAIL" -ne 0 ]]; then
  say ""
  say "Handoff check FAILED. Fix issues or record accepted deviations with engineering."
  exit 1
fi

say ""
say "Handoff check PASSED (structural). Still confirm client approvals in handoff/APPROVAL.md."
exit 0
