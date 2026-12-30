#!/usr/bin/env bash
# Primeros pasos con Git: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Las tres áreas ===

mkdir web-evento
cd web-evento
git init -b main
echo "<h1>Web del evento</h1>" > index.html
echo "body { font-family: sans-serif; }" > estilos.css
echo "# web-evento" > README.md
git add index.html README.md
git commit -m "Primera versión de la página"
git add estilos.css
git commit -m "Añadir estilos"

git status
git ls-files --stage

# === Cuatro tipos de objeto ===

git cat-file -p HEAD
git cat-file -p 'HEAD^{tree}'

# === Etiquetas, blobs y el primer commit ===

git tag -a v1.0.0 -m "Primera versión publicada"
git cat-file -p v1.0.0
git cat-file -p HEAD:README.md
git cat-file -p $(git rev-list --max-parents=0 HEAD)

# === Dentro de .git ===

ls -a .git
cat .git/HEAD
cd ..
git status

git clone web-evento copia-local
cd copia-local
git log --oneline
git remote -v
