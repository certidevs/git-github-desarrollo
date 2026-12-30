#!/usr/bin/env bash
# Introducción a Git: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Instalar Git ===

git --version

# === Tu identidad y la rama inicial ===

git config --global user.name "Ada Práctica"
git config --global user.email "ada@ejemplo.es"
git config --global init.defaultBranch main

git config --global --list --show-origin

# === Crea el proyecto ===

mkdir web-evento
cd web-evento

git init
git status

# === Guarda la primera versión ===

git add index.html README.md
git status
git commit -m "Primera versión de la página"

git add estilos.css
git commit -m "Añadir estilos"
git log --oneline
git status

# === Guarda un cambio ===

echo "h1 { color: navy; }" >> estilos.css
git commit -m "Color del título"

git add estilos.css
git commit -m "Color del título"
git log --oneline
