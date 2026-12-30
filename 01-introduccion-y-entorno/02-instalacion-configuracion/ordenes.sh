#!/usr/bin/env bash
# Instalación y configuración: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Instalar Git ===

git --version

# === Los tres niveles de configuración ===

git config --global user.name "Ada Práctica"
git config --global user.email "ada@ejemplo.es"

mkdir web-evento
cd web-evento
git init -b main
echo "# web-evento" > README.md
git add README.md
git commit -m "Primera versión de la página"

git config user.email "ada.local@ejemplo.es"
git config --get user.email
git config --global --get user.email
git config --list --show-origin

git config --unset user.email

# === El editor ===

git config --global core.editor "code --wait"

# === Los finales de línea ===

git config --global core.autocrlf true

git config --global core.autocrlf input

# === Alias ===

git config --global alias.st "status -sb"
git config --global alias.hist "log --oneline --graph"
git config --global --list --show-origin
git st
git hist

# === La ayuda ===

git comit

git --no-pager help -a | head -20
