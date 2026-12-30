#!/usr/bin/env bash
# Ciclo de vida de los archivos: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === El proyecto de partida ===

mkdir -p modulo-02
cd modulo-02
mkdir web-evento
cd web-evento
git init -b main
git config user.name "Ana Ruiz"
git config user.email "ana@web-evento.example"
printf '# Web-evento\n\nPágina del encuentro.\n' > README.md
printf '<h1>Web-evento</h1>\n' > index.html
printf '<h1>Horario</h1>\n<p>9:00 Apertura de puertas.</p>\n<p>9:30 Bienvenida.</p>\n<p>10:00 Primera charla.</p>\n<p>11:30 Descanso.</p>\n<p>12:00 Segunda charla.</p>\n<p>13:30 Almuerzo.</p>\n<p>15:00 Tercera charla.</p>\n<p>17:00 Clausura.</p>\n' > horario.html
git add .
git commit -m "Crea la página inicial"

git status
git log --oneline

# === Un archivo nuevo ===

printf '<h1>Entradas</h1>\n' > entradas.html
git status
git add entradas.html
git status --short

git commit -m "Añade la página de entradas"

# === Un archivo que cambia ===

printf '<p>Inscripciones abiertas.</p>\n' >> index.html
git status
git diff

git add index.html
git status --short
git diff --staged

# === Sacar un cambio de la preparación ===

git restore --staged index.html
git status --short

# === Se confirma lo preparado, no lo que hay en la carpeta ===

git add index.html
printf '<p>Plazas limitadas.</p>\n' >> index.html
git status --short
git commit -m "Anuncia las inscripciones"
git status --short
git diff

# === Descartar un cambio ===

git restore index.html
git status
cat index.html

# === Preparar solo una parte ===

perl -pi -e 's/<h1>Horario</<h1>Horario 2027</' horario.html
perl -pi -e 's/Clausura\./Clausura y entrega de premios./' horario.html
git add -p horario.html

git status --short
git diff --staged
git diff

# === El atajo git commit -a ===

git commit -m "Actualiza el título del horario"
printf '<h1>Ponentes</h1>\n' > ponentes.html
git commit -a -m "Amplía la clausura"
git status --short

# === Tu turno ===

printf '<p>Entrada gratuita.</p>\n' >> index.html
git add index.html
perl -pi -e 's/<h1>Web-evento</<h1>Web-evento 2027</' index.html
