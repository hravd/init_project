#!/usr/bin/env bash
# Intentionally refuses deploy while PROJECT.md server binding is none.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PROJECT_MD="${ROOT}/PROJECT.md"

echo "REFUSED: init_project has no server binding." >&2
echo "Read: ${PROJECT_MD}" >&2
echo "Prototype handoff only. Engineering must set a real server/site before deploy." >&2
exit 2
