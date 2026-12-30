#!/usr/bin/env bash
set -euo pipefail
if [[ -e web-evento ]]; then
  echo "La carpeta de práctica no está vacía; usa una carpeta limpia." >&2
  exit 1
fi
mkdir web-evento
cd web-evento
git init -b main
git config user.name "Alumno"
git config user.email "alumno"
printf '<h1>Evento de barrio</h1>\n' > index.html
git add index.html
git commit -m "Crea la página del evento"
git switch -c issue/12-titulo
printf '<h1>Evento de barrio: edición final</h1>\n' > index.html
git add index.html
git commit -m "Actualiza el título final"
git switch main
git switch -c update/primavera
printf '<h1>Evento de barrio: edición de primavera</h1>\n' > index.html
git add index.html
git commit -m "Actualiza el título de primavera"
git switch issue/12-titulo
if git merge update/primavera; then
  echo "Se esperaba un conflicto de fusión." >&2
  exit 1
fi
[[ -f "$(git rev-parse --git-path MERGE_HEAD)" ]] || { echo "La fusión falló sin dejar un conflicto." >&2; exit 1; }
echo "Punto de partida preparado: resuelve el conflicto en index.html."
