#!/usr/bin/env bash
# Pull Requests (PR) en GitHub: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Crear el pull request ===

gh pr create --fill --draft

# === Revisar el cambio ===

gh pr checkout 7
git fetch origin
git diff origin/main...HEAD
git log --oneline origin/main..HEAD

# === Fusionar con gh pr merge ===

gh pr ready 7
gh pr merge 7 --squash --delete-branch
git switch main
git pull --ff-only origin main

git switch main
git merge --squash feature/fecha-del-evento
git commit -m "Añade la fecha del evento (#7)"
git push origin main
git push origin --delete feature/fecha-del-evento
git branch -D feature/fecha-del-evento
git log --oneline --graph --all
