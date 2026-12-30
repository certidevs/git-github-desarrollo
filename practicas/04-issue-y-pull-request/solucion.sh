#!/usr/bin/env bash
set -euo pipefail
: "${GH_REPO:?Define GH_REPO como propietario/repositorio de la práctica.}"
: "${GH_ISSUE:?Define GH_ISSUE con el número de la issue.}"
cd web-evento
printf '<p>Bienvenida</p>\n' >> index.html
git add index.html
git commit -m "Añade bienvenida"
git push -u origin bienvenida
gh pr create --repo "$GH_REPO" --title "Añade bienvenida" --body "Closes #${GH_ISSUE}" --base main --draft
