#!/usr/bin/env bash
# GitHub como remoto: las órdenes de la lección, en orden.
# Cópialas de una en una en una terminal abierta en esta carpeta.

# === Prepara el proyecto ===

mkdir web-evento
cd web-evento
git init -b main
printf '# web-evento\n\nPágina del encuentro anual.\n' > README.md
printf '<h1>Web del evento</h1>\n' > index.html
git add README.md index.html
git commit -m "Primera versión de la página"

# === Conecta un remoto y sube main ===

git init --bare -b main ../web-evento.git
git remote add origin ../web-evento.git
git push -u origin main

# === Sube una rama nueva ===

git switch -c horarios
printf '<p>Horarios</p>\n' >> index.html
git commit -am "Añade horarios"
git push

git push -u origin horarios
git branch -vv
git remote -v

# === Identifícate con gh ===

gh auth login

# === Sube el proyecto a GitHub ===

git switch main
git remote set-url origin https://github.com/TU_USUARIO/web-evento.git
git push -u origin main

gh repo create web-evento --private --source=. --push

# === La alternativa: SSH ===

ssh-keygen -t ed25519 -C "ana@example.com"

ls -1 ~/.ssh
cat ~/.ssh/id_ed25519.pub

ssh -T git@github.com

git remote set-url origin git@github.com:TU_USUARIO/web-evento.git
