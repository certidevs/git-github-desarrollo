#!/usr/bin/env bash
# Resolución de conflictos: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === ¿Qué hago cuando Git no sabe juntarlas? ===

mkdir -p modulo-04/conflictos
git clone --branch main --single-branch modulo-03/merge-rebase/web-evento modulo-04/conflictos/web-evento
cd modulo-04/conflictos/web-evento
git config user.name "Ana Ruiz"
git config user.email "ana@ejemplo.dev"
git switch main
git config merge.conflictStyle zdiff3

perl -pi -e 's|<h1>.*</h1>|<h1>Evento de invierno</h1>|' index.html
git add index.html && git commit -m "Prepara el título base del conflicto"

# === Provocar el conflicto en el título ===

git switch -c feature/conflicto-horario
perl -pi -e 's|<h1>.*</h1>|<h1>Apertura a las 18:30</h1>|' index.html
git add index.html && git commit -m "Indica la hora de apertura"
git switch main
perl -pi -e 's|<h1>.*</h1>|<h1>Evento de invierno en el pabellón</h1>|' index.html
git add index.html && git commit -m "Anuncia el pabellón del evento"
git merge feature/conflicto-horario
cat index.html
git status --short

# === Resolver y terminar con merge --continue ===

python3 resolver.py
grep h1 index.html
git add index.html
git merge --continue
git log --oneline --graph --all

# === En un rebase, ours y theirs se cambian ===

git switch -c feature/conflicto-color
perl -pi -e 's/h1 { color: crimson; }/h1 { color: teal; }/' estilos.css
git add estilos.css && git commit -m "Pone el título en verde azulado"
git switch main
perl -pi -e 's/h1 { color: crimson; }/h1 { color: navy; }/' estilos.css
git add estilos.css && git commit -m "Pone el título en azul"
git switch feature/conflicto-color
git rebase main
cat estilos.css

git checkout --theirs estilos.css
grep h1 estilos.css
git add estilos.css
GIT_EDITOR=true git rebase --continue
git log --oneline -3

# === Tu turno ===

git switch main
git switch -c feature/titulo
perl -pi -e 's|<title>.*</title>|<title>Evento de invierno</title>|' index.html
git add index.html && git commit -m "Cambia el título a Evento de invierno"
git switch main
perl -pi -e 's|<title>.*</title>|<title>Evento · 18:30</title>|' index.html
git add index.html && git commit -m "Anuncia la hora en el título"
git merge feature/titulo
cat index.html
perl -0777 -pi -e 's/<<<<<<< HEAD.*?>>>>>>>[^\n]*/  <title>Evento de invierno · 18:30<\/title>/s' index.html
git add index.html
GIT_EDITOR=true git merge --continue
git log --oneline --graph --all
