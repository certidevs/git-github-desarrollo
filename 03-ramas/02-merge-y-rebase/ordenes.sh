#!/usr/bin/env bash
# Merge vs rebase: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === ¿Cómo junto dos ramas? ===

mkdir -p modulo-03/merge-rebase
git clone --branch main --single-branch modulo-03/ramas/web-evento modulo-03/merge-rebase/web-evento
cd modulo-03/merge-rebase/web-evento
git config user.name "Ana Ruiz"
git config user.email "ana@ejemplo.dev"

git switch main

# === Merge: conservar el historial ===

git switch -c feature/horario
perl -pi -e 's|<h1>.*</h1>|<h1>Evento de invierno · 18:30</h1>|' index.html
git add index.html && git commit -m "Añade la hora del evento"
git switch main
perl -pi -e 's|<title>.*</title>|<title>Polideportivo · entradas</title>|' index.html
git add index.html && git commit -m "Añade el aviso de entradas"
git merge -m "Merge branch 'feature/horario'" feature/horario
git log --oneline --graph --all

# === Rebase: reescribir sobre la punta nueva ===

git switch -c feature/ubicacion
perl -pi -e 's|<title>.*</title>|<title>Pabellón central</title>|' index.html
git add index.html && git commit -m "Añade la sede al título de la pestaña"
git switch main
printf 'p { margin: 0; }\n' >> estilos.css
git add estilos.css && git commit -m "Quita el margen de los párrafos"
git switch feature/ubicacion
git rebase main
git log --oneline --graph --all

# === Rebase interactivo: reword, squash y drop ===

git switch main
git switch -c feature/resumen
printf 'El recinto abre a las 17:00.\n' >> README.md
git add README.md && git commit -m "Añade el resumen del evento"
perl -pi -e 's/recinto/centro/' README.md
git add README.md && git commit -m "Corrige una palabra del resumen"
printf 'La puerta principal abre a las 16:45.\n' >> README.md
git add README.md && git commit -m "Añade la nota de la sede"
git switch main
printf 'p { padding: 1rem; }\n' >> estilos.css
git add estilos.css && git commit -m "Añade el relleno de los párrafos"
git switch feature/resumen
GIT_EDITOR=true GIT_SEQUENCE_EDITOR="python3 editar_todo.py" git rebase -i main
git log --oneline --graph --all
git show -s --format=%B HEAD

# === Conflicto en un rebase: abortar o continuar ===

git switch main
git switch -c feature/fiesta
perl -pi -e 's|<h1>.*</h1>|<h1>Bienvenidos a la fiesta</h1>|' index.html
git add index.html && git commit -m "Cambia el encabezado por la fiesta"
git switch main
perl -pi -e 's|<h1>.*</h1>|<h1>Evento de invierno en el pabellón</h1>|' index.html
git add index.html && git commit -m "Cambia el encabezado por el de invierno"
git switch feature/fiesta
git rebase main
git status
git rebase --abort
git log --oneline -2

git switch main
git switch -c feature/color
perl -pi -e 's/h1 { color: navy; }/h1 { color: teal; }/' estilos.css
git add estilos.css && git commit -m "Pone el título en verde azulado"
git switch main
perl -pi -e 's/h1 { color: navy; }/h1 { color: crimson; }/' estilos.css
git add estilos.css && git commit -m "Pone el título en rojo"
git switch feature/color
git rebase main
git status --short
git checkout --theirs estilos.css
grep h1 estilos.css
git add estilos.css
GIT_EDITOR=true git rebase --continue
git log --oneline -3

# === Tu turno ===

git switch main
git switch -c feature/precio
perl -pi -e 's|<title>.*</title>|<title>Entradas</title>|' index.html
git add index.html && git commit -m "Cambia el título a Entradas"
git log --oneline -1
git switch main
printf 'h2 { color: navy; }\n' >> estilos.css
git add estilos.css && git commit -m "Añade el color del subtítulo"
git switch feature/precio
git rebase main
git log --oneline -1
git switch main

git switch main
