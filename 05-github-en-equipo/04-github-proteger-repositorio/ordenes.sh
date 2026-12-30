#!/usr/bin/env bash
# Proteger el repositorio y los secretos: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Un ruleset para main ===

gh ruleset check --default

# === Evitar que una clave llegue al repositorio ===

printf 'CLAVE_DE_PRUEBA=no-es-una-clave-real\n' > .env
git check-ignore -v .env
git add .gitignore
git status --short
git commit -m "Ignora .env"

printf '%s' "$VALOR_DEL_SECRETO" | gh secret set NOMBRE_DEL_SECRETO

gh secret set --help
