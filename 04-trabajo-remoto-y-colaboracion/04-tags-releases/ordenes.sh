#!/usr/bin/env bash
# Etiquetas tags y releases: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Prepara el proyecto ===

mkdir versiones
cd versiones
git init --bare -b main remoto.git
git clone remoto.git web-evento
cd web-evento
git config user.name "Ana Ruiz"
git config user.email "ana@example.com"
printf '<h1>Web evento</h1>\n<p>Texto base.</p>\n' > index.html
git add index.html
git commit -m "Primera versión de la web del evento"
git push -u origin main
printf '<p>Horarios</p>\n' >> index.html
git commit -am "Añade horarios"
git push

# === Etiquetas ligeras y anotadas ===

git tag v0.8.0 HEAD~1
git tag -a v0.9.0 -m "Primera versión pública"
git tag -l
git show --no-patch v0.9.0

# === Sube las etiquetas ===

git push --follow-tags
git ls-remote --tags origin

# === Vuelve a una versión ===

git switch --detach v0.9.0
git status -sb
git log --oneline -1
git switch main

# === Publica una versión ===

printf '<p>Bienvenida</p>\n' >> index.html
git commit -am "Añade bienvenida"
git tag -a v1.0.0 -m "Lanzamiento 1.0.0"
git push --follow-tags
git log --oneline v0.9.0..v1.0.0

gh release create v1.0.0 --generate-notes

# === Describe y borra etiquetas ===

git describe
printf '<p>Contacto</p>\n' >> index.html
git commit -am "Añade contacto"
git describe
git push origin v0.8.0
git push origin --delete v0.8.0
git tag -d v0.8.0
git tag -l
