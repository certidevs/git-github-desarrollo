#!/usr/bin/env bash
# Ramas: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === ¿Cómo pruebo algo sin romper main? ===

mkdir -p modulo-03/ramas
cd modulo-03/ramas
mkdir web-evento && cd web-evento
git init -b main
git config user.name "Ana Ruiz"
git config user.email "ana@ejemplo.dev"

printf '<!DOCTYPE html>\n<html lang="es">\n<head>\n  <meta charset="utf-8">\n  <title>Web del evento</title>\n  <link rel="stylesheet" href="estilos.css">\n</head>\n<body>\n  <h1>Bienvenidos al evento</h1>\n</body>\n</html>\n' > index.html
printf 'body { font-family: sans-serif; }\n' > estilos.css
printf '# Web del evento\n\nLa página del encuentro.\n' > README.md

git add .
git commit -m "Crea la página del evento"
printf 'h1 { color: navy; }\n' >> estilos.css
git add estilos.css
git commit -m "Añade el color del título"

git switch -c feature/horario
perl -pi -e 's/Bienvenidos al evento/Bienvenidos al evento · 18:30/' index.html
git add index.html
git commit -m "Añade la hora del evento"
git log --oneline --graph --all

git switch -
git log --oneline -1

# === Fusionar: fast-forward y commit de fusión ===

git merge feature/horario
git log --oneline --graph --all

git switch -c feature/ubicacion
perl -pi -e 's|<title>.*</title>|<title>Polideportivo</title>|' index.html
git add index.html
git commit -m "Añade la sede al título de la pestaña"
git switch main
printf 'p { margin: 0; }\n' >> estilos.css
git add estilos.css
git commit -m "Quita el margen de los párrafos"
git merge -m "Merge branch 'feature/ubicacion'" feature/ubicacion
git log --oneline --graph --all

git switch -c feature/noticia
printf 'La entrada es gratuita.\n' >> README.md
git add README.md && git commit -m "Añade la nota de la entrada gratuita"
git switch main
git merge --no-ff -m "Merge branch 'feature/noticia'" feature/noticia
git log --oneline --graph --all

# === Borrar ramas sin perder commits ===

git branch -d feature/horario
git branch -d feature/ubicacion
git switch -c feature/experimental
printf 'h1 { font-size: 3rem; }\n' >> estilos.css
git add estilos.css
git commit -m "Prueba un título más grande"
git switch main
git branch -d feature/experimental
