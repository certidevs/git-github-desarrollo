#!/usr/bin/env bash
# Deshacer cambios: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === ¿Cómo deshaces cambios y recuperas lo perdido? ===

git switch main

# === Revert: deshacer lo publicado sin reescribir ===

perl -pi -e 's/h1 { color: navy; }/h1 { color: crimson; }/' estilos.css
git add estilos.css && git commit -m "Pone el título en rojo"
git revert --no-edit HEAD
grep h1 estilos.css
git log --oneline -3

# === Reset: mover HEAD y decidir qué pasa con el cambio ===

perl -pi -e 's|<h1>.*</h1>|<h1>Evento a las 18:30</h1>|' index.html
git add index.html && git commit -m "Añade la hora del evento"
git reset --soft HEAD~1
git status --short
git log --oneline -1

git restore --staged index.html
perl -pi -e 's|<h1>.*</h1>|<h1>Evento de invierno</h1>|' index.html
git add index.html && git commit -m "Cambia el encabezado por el de invierno"
git reset --mixed HEAD~1
git status --short
git log --oneline -1

# === Reflog: recuperar el commit enterrado ===

git add index.html && git commit -m "Cambia el encabezado por el de invierno"
git reset --hard HEAD~1
grep h1 index.html
git reflog
git reset --hard 'HEAD@{1}'
git log --oneline -2

# === Restore: descartar lo no confirmado ===

perl -pi -e 's|<h1>.*</h1>|<h1>Evento temporal</h1>|' index.html
git status --short
git restore index.html
git status --short
grep h1 index.html

# === Tu turno ===

perl -pi -e 's|<title>.*</title>|<title>Entrada · 18:30</title>|' index.html
git add index.html && git commit -m "Añade la hora al título"
git reset --soft HEAD~1
git status --short
git commit -m "Añade la hora al título de la pestaña"
git reset --hard HEAD~1
git reflog
git reset --hard 'HEAD@{1}'
git log --oneline -2
