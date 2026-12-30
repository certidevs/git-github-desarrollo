#!/usr/bin/env bash
# Contribuir con forks: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Crear el fork y clonar ===

gh repo fork octocat/Spoon-Knife --clone

cd Spoon-Knife
git remote -v

git remote add upstream https://github.com/octocat/Spoon-Knife.git
git remote -v

# === Actualizar tu copia local ===

git fetch upstream
git switch main
git merge upstream/main
git push origin main
git log --oneline --graph --all

# === Proponer el cambio desde el fork ===

git switch -c feature/sala-norte
printf '<h1>Evento de barrio 2026</h1>\n<p>3 de mayo de 2026</p>\n<p>Horario de 10 a 14</p>\n<p>Sala norte</p>\n' > index.html
git add index.html
git commit -m "Añade la sala norte"
git push -u origin feature/sala-norte
git log --oneline upstream/main..HEAD

gh pr create --repo miusuario/Spoon-Knife --base main --head feature/sala-norte --title "Añade la sala norte" --body "Añade una sala a la página del evento."

git fetch upstream
git switch feature/sala-norte
git merge upstream/main
git push origin feature/sala-norte
