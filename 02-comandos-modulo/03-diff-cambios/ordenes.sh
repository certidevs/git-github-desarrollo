#!/usr/bin/env bash
# Comparación y revisión de cambios: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === El proyecto de partida ===

mkdir -p modulo-02/diff-revision
cd modulo-02/diff-revision
mkdir web-evento
cd web-evento
git init -b main
git config user.name "Ana Ruiz"
git config user.email "ana@web-evento.example"
printf '# Web-evento\n\nPágina del encuentro.\n' > README.md
printf '<h1>Web-evento</h1>\n' > index.html
printf '<h1>Horario 2027</h1>\n<p>9:00 Apertura de puertas.</p>\n<p>9:30 Bienvenida.</p>\n<p>10:00 Primera charla.</p>\n<p>11:30 Descanso.</p>\n<p>12:00 Segunda charla.</p>\n<p>13:30 Almuerzo.</p>\n<p>15:00 Tercera charla.</p>\n<p>17:00 Clausura.</p>\n' > horario.html
git add .
FECHA="2026-11-02T10:00:00+01:00"
GIT_AUTHOR_DATE=$FECHA GIT_COMMITTER_DATE=$FECHA git commit -m "Crea la página inicial con el horario completo"

# === Cuánto ha cambiado ===

printf '<h1>Web-evento 2027</h1>\n<p>Inscripciones abiertas.</p>\n' > index.html
perl -pi -e 's/17:00 Clausura/18:00 Clausura/' horario.html
printf '<h1>Inscripciones</h1>\n' > inscripciones.html
git diff --stat
git status --short

# === Leer los cambios ===

git diff

# === Preparar solo lo que quieres ===

git add index.html
git diff --staged

git diff HEAD

# === Descartar lo que no pediste ===

git restore horario.html
rm inscripciones.html
git status --short
git commit -m "Anuncia las inscripciones"

# === ¿Quién tocó esta línea? ===

perl -pi -e 's/17:00 Clausura/18:00 Clausura/' horario.html
git add horario.html
FECHA="2026-12-07T10:00:00+01:00"
GIT_AUTHOR_DATE=$FECHA GIT_COMMITTER_DATE=$FECHA git commit --author="Luis Ortega <luis@web-evento.example>" -m "Retrasa la clausura a las 18:00"
git blame horario.html

git blame -L 7,9 horario.html

# === Commits que solo cambian el formato ===

perl -pi -e 's/^/  /' horario.html
git add horario.html
FECHA="2026-12-14T10:00:00+01:00"
GIT_AUTHOR_DATE=$FECHA GIT_COMMITTER_DATE=$FECHA git commit -m "Cambia la sangría del horario"
git blame -L 7,9 horario.html

git rev-parse HEAD > .git-blame-ignore-revs
git blame -L 7,9 horario.html

git add .git-blame-ignore-revs
git commit -m "Ignora en blame el commit de formato"

# === Tu turno ===

perl -pi -e 's/11:30 Descanso/11:45 Descanso/' horario.html
git add horario.html
printf '<p>18:30 Cena.</p>\n' >> horario.html
