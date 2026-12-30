#!/usr/bin/env bash
set -euo pipefail
cd web-evento
printf '<h1>Evento de barrio: edición final de primavera</h1>\n' > index.html
git add index.html
git commit -m "Resuelve el conflicto de títulos"
