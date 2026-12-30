#!/usr/bin/env bash
set -euo pipefail
: "${GH_REPO:?Define GH_REPO como propietario/repositorio de un repositorio vacío que controles.}"
gh auth status >/dev/null
gh repo view "$GH_REPO" --json nameWithOwner --jq .nameWithOwner >/dev/null
if [[ -e web-evento ]]; then
  echo "La carpeta de práctica no está vacía; usa una carpeta limpia." >&2
  exit 1
fi
mkdir web-evento
cd web-evento
git init -b main
git config user.name "Alumno"
git config user.email "alumno"
printf '<h1>Encuentro de barrio</h1>\n' > index.html
git add index.html
git commit -m "Crea la página del evento"
git remote add origin "https://github.com/${GH_REPO}.git"
git push -u origin main
git switch -c bienvenida
echo "Punto de partida preparado. Crea la issue y completa el pull request indicado en README.md."
