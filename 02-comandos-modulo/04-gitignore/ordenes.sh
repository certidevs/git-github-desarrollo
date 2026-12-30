#!/usr/bin/env bash
# gitignore y archivos temporales: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Un .env que ya está dentro ===

mkdir -p modulo-02/gitignore
cd modulo-02/gitignore
mkdir web-evento
cd web-evento
git init -b main
git config user.name "Ana Ruiz"
git config user.email "ana@web-evento.example"
printf '# Web-evento\n' > README.md
git add README.md
git commit -m "Crea la página inicial"
printf 'CLAVE_DE_EJEMPLO=no-es-una-clave-real\n' > .env
git add .env
git commit -m "Añade la configuración local"

git check-ignore -v .env
git ls-files .env

# === Dejar de seguirlo ===

git rm --cached .env
git check-ignore -v .env
git add .gitignore
git commit -m "Deja de seguir .env"

# === El historial lo conserva ===

git show HEAD~1:.env

printf 'CLAVE_DE_EJEMPLO=pon-aqui-tu-clave\n' > .env.example
git add .env.example
git commit -m "Añade la plantilla de configuración"
git log --oneline

# === Patrones ===

printf '12:00 Inicio\n' > debug.log
mkdir build
printf '<h1>Salida</h1>\n' > build/salida.html
printf '*.log\n/build/\n' >> .gitignore
git check-ignore -v debug.log build/salida.html
git status --short

# === Excepciones ===

printf '12:01 Fallo grave\n' > importante.log
printf '!importante.log\n' >> .gitignore
git check-ignore -v importante.log
git status --short
git add .gitignore
git commit -m "Ignora registros y compilación"

# === Tu turno ===

printf '/todo.txt\n' >> .gitignore
mkdir docs
printf 'pendiente\n' > todo.txt
printf 'pendiente\n' > docs/todo.txt
