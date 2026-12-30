#!/usr/bin/env bash
set -euo pipefail
repo=web-evento
[[ -d "$repo/.git" ]] || { echo "No existe web-evento/.git." >&2; exit 1; }
[[ "$(git -C "$repo" branch --show-current)" == bienvenida ]] || { echo "Cambia a la rama bienvenida." >&2; exit 1; }
grep -Fxq '<p>Bienvenida</p>' "$repo/index.html" || { echo "Falta la línea de bienvenida." >&2; exit 1; }
[[ "$(git -C "$repo" log -1 --format=%s)" == "Añade bienvenida" ]] || { echo "Falta el commit Añade bienvenida." >&2; exit 1; }
[[ "$(git -C "$repo" rev-parse --abbrev-ref --symbolic-full-name '@{upstream}')" == origin/bienvenida ]] || { echo "La rama no tiene origin/bienvenida como upstream." >&2; exit 1; }
[[ -z "$(git -C "$repo" status --porcelain)" ]] || { echo "Quedan cambios sin confirmar." >&2; exit 1; }
echo "Correcto: bienvenida está confirmada y subida al remoto."
