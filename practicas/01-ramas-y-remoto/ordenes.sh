#!/usr/bin/env bash
set -euo pipefail
if [[ -e web-evento || -e web-evento.git ]]; then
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
git init --bare -b main ../web-evento.git
git remote add origin ../web-evento.git
git push -u origin main
git switch -c bienvenida
