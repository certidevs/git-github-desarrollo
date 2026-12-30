#!/usr/bin/env bash
# Stash de cambios entre ramas: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === ¿Cómo aparco un cambio a medias? ===

git switch main

# === Aparcar con stash push -u ===

perl -pi -e 's|<h1>.*</h1>|<h1>Horario provisional</h1>|' index.html
printf '18:30\n' > horario.txt
git status --short
git stash push -u -m "Hora del evento sin terminar"
git status --short
git stash list

# === Recuperar con apply: la entrada se queda ===

git switch -c feature/stash-horario
git stash apply
git status --short
git stash list

git add . && git commit -m "Añade la hora y el horario"

# === Un pop con conflicto conserva la entrada ===

git switch main
perl -pi -e 's|<h1>.*</h1>|<h1>Evento de invierno</h1>|' index.html
git add index.html && git commit -m "Cambia el encabezado por el de invierno"
printf 'p { padding: 1rem; }\n' >> estilos.css
git stash push -m "Relleno sin terminar"
git stash list
git stash pop stash@{1}
git status --short
git stash list

perl -0777 -pi -e 's/<<<<<<< Updated upstream.*?>>>>>>> Stashed changes/  <h1>Evento de invierno · 18:30<\/h1>/s' index.html
grep h1 index.html
git add .
git commit -m "Resuelve el conflicto de la hora y añade el horario"
git stash drop stash@{1}
git stash list

git stash show -p stash@{0}
git stash pop
git status --short
git stash list
git add estilos.css && git commit -m "Añade el relleno de los párrafos"

# === Tu turno ===

git switch main
perl -pi -e 's/h1 { color: navy; }/h1 { color: teal; }/' estilos.css
git stash push -u -m "Color sin terminar"
git switch -c feature/stash-color
git stash pop
git stash list
git add estilos.css && git commit -m "Cambia el color del título"
