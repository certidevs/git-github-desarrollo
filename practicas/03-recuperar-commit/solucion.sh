#!/usr/bin/env bash
set -euo pipefail
cd web-evento
commit_perdido="$(git reflog --format=%H | sed -n '2p')"
[[ -n "$commit_perdido" ]] || { echo "No se encuentra el commit anterior en reflog." >&2; exit 1; }
git branch rescate "$commit_perdido"
git switch main
