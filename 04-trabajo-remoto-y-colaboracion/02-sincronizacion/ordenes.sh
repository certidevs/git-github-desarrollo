#!/usr/bin/env bash
# Sincronización con remotos: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Prepara las dos carpetas ===

mkdir sincronizacion
cd sincronizacion
git init --bare -b main remoto.git
git clone remoto.git ana
cd ana
git config user.name "Ana Ruiz"
git config user.email "ana@example.com"
printf '<h1>Web evento</h1>\n<p>Texto base.</p>\n' > index.html
printf 'body { font-family: sans-serif; }\n' > estilos.css
git add index.html estilos.css
git commit -m "Primera versión de la web del evento"
git push -u origin main
cd ..
git clone remoto.git luis
cd luis
git config user.name "Luis Prado"
git config user.email "luis@example.com"
cd ..

# === Fetch: mirar antes de integrar ===

cd ana
printf '<p>Horarios</p>\n' >> index.html
git commit -am "Añade horarios"
git push
cd ../luis
git fetch
git log --oneline main..origin/main
git status -sb

# === Pull: integrar lo que hay ===

git pull --no-rebase
git log --oneline -2

# === Cuando el push se rechaza ===

cd ../ana
printf '<p>Contacto</p>\n' >> index.html
git commit -am "Añade contacto"
git push
cd ../luis
printf 'h1 { color: navy; }\n' >> estilos.css
git commit -am "Cambia el color del título"
git log --oneline origin/main..main
git status -sb
git push

# === Integra con una fusión ===

git pull
git pull --no-rebase
git log --oneline --graph -4
git push

git config --global pull.rebase false

# === Integra con rebase ===

cd ../ana
git pull --no-rebase
printf '<p>Programa</p>\n' >> index.html
git commit -am "Añade programa"
git push
cd ../luis
printf 'p { line-height: 1.5; }\n' >> estilos.css
git commit -am "Separa las líneas"
git fetch
git log --oneline main..origin/main
git pull --rebase
git log --oneline -3
git push
git branch -vv

# === Limpia las ramas borradas ===

cd ../ana
git switch -c borrable
git push -u origin borrable
cd ../luis
git fetch
cd ../ana
git switch main
git branch -d borrable
git push origin --delete borrable
cd ../luis
git fetch --prune
git branch -r
