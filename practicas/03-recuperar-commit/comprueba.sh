#!/usr/bin/env bash
set -euo pipefail
repo=web-evento
[[ -d "$repo/.git" ]] || { echo "No existe web-evento/.git." >&2; exit 1; }
git -C "$repo" show rescate:index.html 2>/dev/null | grep -Fxq '<p>Horario provisional: 10:00</p>' || { echo "La rama rescate no contiene el commit recuperado." >&2; exit 1; }
if git -C "$repo" show main:index.html | grep -Fq 'Horario provisional'; then
  echo "main debe seguir en el commit anterior." >&2
  exit 1
fi
[[ "$(git -C "$repo" branch --show-current)" == main ]] || { echo "Vuelve a main al terminar la recuperación." >&2; exit 1; }
echo "Correcto: el commit se recuperó en rescate y main sigue intacta."
