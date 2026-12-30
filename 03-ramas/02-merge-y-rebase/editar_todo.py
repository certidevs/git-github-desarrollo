import sys

lineas = open(sys.argv[1]).read().splitlines()
salida = []
for linea in lineas:
    if linea.startswith("pick") and "Corrige una palabra" in linea:
        linea = "squash" + linea[4:]
    if linea.startswith("pick") and "Añade la nota de la sede" in linea:
        linea = "drop" + linea[4:]
    salida.append(linea)
open(sys.argv[1], "w").write("\n".join(salida) + "\n")
