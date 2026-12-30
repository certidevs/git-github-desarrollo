#!/usr/bin/env bash
# Git con Visual Studio Code: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Prepara el proyecto ===

mkdir evento-vscode
cd evento-vscode
git init -b main
git config user.name "Ana Ruiz"
git config user.email "ana@example.com"
printf '<h1>Web evento</h1>\n<p>Texto base.</p>\n' > index.html
git add index.html
git commit -m "Primera versión de la web del evento"
printf '<p>Horarios</p>\n' >> index.html
git commit -am "Añade horarios"
printf '<p>Bienvenida</p>\n' >> index.html
git init --bare -b main ../evento-vscode.git
git remote add origin ../evento-vscode.git
code .

# === El historial de un fichero: Timeline y blame ===

git log --oneline --graph --all
git log --oneline -- index.html

# === Resuelve un conflicto ===

git merge titulo

# === Tu turno ===

git log --oneline --graph -4
head -n 1 index.html
