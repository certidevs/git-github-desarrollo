#!/usr/bin/env bash
# Proyecto final de Git y GitHub: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Paso 1: issue y rama ===

gh issue create --title "Cambia el título final de la página" --body "El título debe indicar que es la edición final."
git switch -c issue/21-titulo-final
printf '<h1>Evento de barrio 2026 - edición final</h1>\n' > index.html
git add index.html
git commit -m "Cambia el título final Closes #21"
git push -u origin issue/21-titulo-final
git log --oneline --graph --all

# === Paso 2: integrar el cambio de otra rama ===

git switch main
git pull --ff-only origin main
git switch -c update/primavera
printf '<h1>Evento de barrio 2026 - edición de primavera</h1>\n' > index.html
git add index.html
git commit -m "Cambia el título para primavera"
git push -u origin update/primavera
gh pr create --title "Cambia el título para primavera" --body "Actualiza el título del evento." --base main

gh pr merge --squash --delete-branch
git switch main
git pull --ff-only origin main
git switch issue/21-titulo-final
git fetch origin
git merge origin/main
git status --short
cat index.html

printf '<h1>Evento de barrio 2026 - edición final de primavera</h1>\n' > index.html
git add index.html
git merge --continue
git push origin issue/21-titulo-final

# === Paso 3: pull request y fusión ===

gh pr create --title "Cambia el título final" --body "Closes #21" --base main --draft

gh pr ready
gh pr merge --squash --delete-branch

# === Paso 4: release v1.0.0 ===

git switch main
git pull --ff-only origin main
git tag -a v1.0.0 -m "Primera versión pública"
git push origin v1.0.0
gh release create v1.0.0 --notes-from-tag

gh release create --help
