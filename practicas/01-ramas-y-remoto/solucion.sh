#!/usr/bin/env bash
set -euo pipefail
cd web-evento
printf '<p>Bienvenida</p>\n' >> index.html
git add index.html
git commit -m "Añade bienvenida"
git push -u origin bienvenida
