#!/usr/bin/env bash
# Crear y organizar Issues en GitHub: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Crear un issue con gh issue create ===

gh issue create \
  --title "Cambia el título de la página del evento" \
  --body "El título principal debe incluir el año del evento." \
  --label enhancement \
  --assignee @me

gh issue create --help

# === La rama y el commit llevan el número ===

git switch -c issue/12-titulo
printf '<h1>Evento de barrio 2026</h1>\n' > index.html
git add index.html
git commit -m "Actualiza el título Closes #12"
git push -u origin issue/12-titulo
git log --oneline --graph --all

# === Fusionar en local y cerrar el issue en GitHub ===

git switch main
git merge --no-ff issue/12-titulo -m "Fusiona la rama del issue 12"
git push origin main
git log --oneline --graph --all

gh pr create --title "Actualiza el título de la página" --body "Closes #12" --base main

# === Tu turno ===

gh issue create \
  --title "Añade la fecha del evento" \
  --body "La página debe mostrar la fecha junto al título."
