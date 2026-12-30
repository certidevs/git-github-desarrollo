#!/usr/bin/env bash
set -euo pipefail
repo=web-evento
[[ -d "$repo/.git" ]] || { echo "No existe web-evento/.git." >&2; exit 1; }
[[ -z "$(git -C "$repo" diff --name-only --diff-filter=U)" ]] || { echo "Aún hay conflictos sin resolver." >&2; exit 1; }
grep -Fxq '<h1>Evento de barrio: edición final de primavera</h1>' "$repo/index.html" || { echo "El título final no contiene las dos propuestas." >&2; exit 1; }
[[ -z "$(git -C "$repo" status --porcelain)" ]] || { echo "Quedan cambios sin confirmar." >&2; exit 1; }
[[ "$(git -C "$repo" show -s --format=%P HEAD | wc -w | tr -d ' ')" == 2 ]] || { echo "La resolución no está en un commit de fusión." >&2; exit 1; }
echo "Correcto: el conflicto está resuelto en un commit de fusión."
