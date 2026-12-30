#!/usr/bin/env bash
# Comandos básicos: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Un historial con cuatro commits ===

mkdir -p modulo-02/comandos-basicos
cd modulo-02/comandos-basicos
mkdir web-evento
cd web-evento
git init -b main
git config user.name "Ana Ruiz"
git config user.email "ana@web-evento.example"

printf '# Web-evento\n' > README.md
printf '<h1>Web-evento</h1>\n' > index.html
git add .
FECHA="2026-09-07T10:00:00+01:00"
GIT_AUTHOR_DATE=$FECHA GIT_COMMITTER_DATE=$FECHA git commit -m "Crea la página inicial"

printf '<h1>Horario</h1>\n' > horario.html
git add horario.html
FECHA="2026-10-05T10:00:00+01:00"
GIT_AUTHOR_DATE=$FECHA GIT_COMMITTER_DATE=$FECHA git commit --author="Luis Ortega <luis@web-evento.example>" -m "Añade la página de horario"

printf '<h1>Horario 2027</h1>\n' > horario.html
git add horario.html
FECHA="2026-11-02T10:00:00+01:00"
GIT_AUTHOR_DATE=$FECHA GIT_COMMITTER_DATE=$FECHA git commit -m "Actualiza el título del horario"

printf '<h1>Entradas</h1>\n' > entradas.html
git add entradas.html
FECHA="2026-12-07T10:00:00+01:00"
GIT_AUTHOR_DATE=$FECHA GIT_COMMITTER_DATE=$FECHA git commit --author="Luis Ortega <luis@web-evento.example>" -m "Añade la página de entradas"

# === El historial completo ===

git log

# === Una línea por commit ===

git log --oneline --graph --all

# === Los archivos de cada commit ===

git log --oneline --stat

# === Abrir un commit ===

git show HEAD~1

git show HEAD~2:horario.html

# === Seguir un archivo ===

git log -p -- horario.html

# === Filtrar el historial ===

git log --author="Luis Ortega" --oneline

git log --since="2026-10-01" --oneline
git log --since="2026-10-01" --until="2026-11-30" --oneline

git log --grep="horario" --oneline

git log --author="Luis Ortega" --grep="horario" --oneline

# === Tu turno ===

printf '<p>Entrada gratuita.</p>\n' >> entradas.html
git add entradas.html
git commit -m "Añade el precio de las entradas"
