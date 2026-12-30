import re

ruta = "index.html"
texto = open(ruta).read()
texto = re.sub(
    r"<<<<<<<.*?>>>>>>>[^\n]*\n",
    "  <h1>Evento de invierno en el pabellón · apertura a las 18:30</h1>\n",
    texto,
    flags=re.S,
)
open(ruta, "w").write(texto)
