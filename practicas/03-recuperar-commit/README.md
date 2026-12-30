# Recupera un commit con reflog

`ordenes.sh` crea un commit con un aviso temporal y mueve `main` una posición hacia atrás, dejando el commit local en el reflog. Usa `git reflog` para localizarlo, crea la rama `rescate` desde ese commit y ejecuta `comprueba.sh` desde la carpeta que contiene `web-evento`.
