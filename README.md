# Git y GitHub: material de práctica

Este repositorio reúne los ficheros que se usan en las lecciones de [Git y GitHub en CertiDevs](https://certidevs.com/particulares/cursos/git/). No sustituye las explicaciones del curso. Cada carpeta de lección incluye sus ficheros y, cuando procede, `ordenes.sh` con la secuencia de comandos.

## Empezar

Necesitas Git, Bash y GitHub CLI (`gh`). Clona el repositorio y sigue las lecciones en el orden de la tabla. Para practicar sin cambiar este repositorio, crea una copia o una carpeta de trabajo vacía. Las prácticas con GitHub requieren una cuenta y un repositorio de prueba que controles.

```bash
git clone https://github.com/certidevs/git-github-desarrollo.git
cd git-github-desarrollo
```

## Lecciones

| Módulo | Lección | Carpeta |
|---|---|---|
| Introducción y entorno | Introducción | `01-introduccion-y-entorno/01-introduccion/` |
| Introducción y entorno | Instalación y configuración | `01-introduccion-y-entorno/02-instalacion-configuracion/` |
| Introducción y entorno | Estructura de repositorios | `01-introduccion-y-entorno/03-estructura-repositorios/` |
| Comandos | Estados de archivos | `02-comandos-modulo/01-estados-archivos-untracked-modified-staged-committed/` |
| Comandos | Comandos básicos | `02-comandos-modulo/02-comandos-basicos/` |
| Comandos | Ver cambios | `02-comandos-modulo/03-diff-cambios/` |
| Comandos | Ignorar archivos | `02-comandos-modulo/04-gitignore/` |
| Ramas | Ramas | `03-ramas/01-ramas/` |
| Ramas | Merge y rebase | `03-ramas/02-merge-y-rebase/` |
| Ramas | Conflictos | `03-ramas/03-conflictos/` |
| Ramas | Stash | `03-ramas/04-stash/` |
| Ramas | Revert, reset y restore | `03-ramas/05-revert-reset-restore-deshacer-cambios/` |
| Trabajo remoto | GitHub como remoto | `04-trabajo-remoto-y-colaboracion/01-github/` |
| Trabajo remoto | Sincronización | `04-trabajo-remoto-y-colaboracion/02-sincronizacion/` |
| Trabajo remoto | Visual Studio Code | `04-trabajo-remoto-y-colaboracion/03-visual-studio-code/` |
| Trabajo remoto | Tags y releases | `04-trabajo-remoto-y-colaboracion/04-tags-releases/` |
| GitHub en equipo | Issues y proyectos ágiles | `05-github-en-equipo/01-github-issues-proyectos-agile/` |
| GitHub en equipo | Pull requests | `05-github-en-equipo/02-github-pull-request/` |
| GitHub en equipo | Forks | `05-github-en-equipo/03-github-forks/` |
| GitHub en equipo | Proteger el repositorio | `05-github-en-equipo/04-github-proteger-repositorio/` |
| GitHub en equipo | Proyecto final | `05-github-en-equipo/05-github-proyecto-final/` |

## Prácticas autocontenidas

Las prácticas de `practicas/` preparan un repositorio `web-evento` en una carpeta limpia. Ejecuta `ordenes.sh` una vez, completa el trabajo del `README.md` de esa práctica y ejecuta `comprueba.sh`. La práctica de GitHub usa `GH_REPO=propietario/repositorio` para trabajar en un repositorio de prueba tuyo.

```bash
mkdir /tmp/practica-git
cd /tmp/practica-git
bash /ruta/al/repositorio/practicas/01-ramas-y-remoto/ordenes.sh
```

La web del evento es estática y no necesita dependencias ni servicios externos. La práctica de GitHub sí necesita conexión y autenticación con `gh auth login`.
