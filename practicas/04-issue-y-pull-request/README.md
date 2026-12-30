# Abre una issue y una pull request

Usa un repositorio vacío que controles. Define `GH_REPO=propietario/repositorio` y ejecuta `ordenes.sh` desde una carpeta limpia; el script crea `web-evento`, publica `main` y deja una rama `bienvenida`. Abre una issue para añadir el texto de bienvenida, añade `<p>Bienvenida</p>` en esa rama, confirma y súbela. Abre un pull request como borrador con `Closes #N`, revisa el diff con `gh pr diff` y deja el PR sin fusionar. Ejecuta `GH_REPO=... GH_ISSUE=N GH_PR=N bash comprueba.sh`.
