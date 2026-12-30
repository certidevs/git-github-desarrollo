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
printf '<h1>Encuentro de barrio</h1>\n' > index.html
git add index.html
git commit -m "Crea la página del evento"
printf '<p>Horario provisional: 10:00</p>\n' >> index.html
git add index.html
git commit -m "Añade el horario provisional"
git reset --hard HEAD~1
