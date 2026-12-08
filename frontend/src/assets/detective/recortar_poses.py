
from pathlib import Path
from PIL import Image

CARPETA = Path(__file__).resolve().parent
IMAGEN = CARPETA / "poses-detective.webp"

POSES = [
    ("akinoailu-inicio.webp", 0, 0),
    ("akinoailu-pensando.webp", 1, 0),
    ("akinoailu-preguntando.webp", 0, 1),
    ("akinoailu-adivinando.webp", 1, 1),
    ("akinoailu-error.webp", 0, 2),
    ("akinoailu-final.webp", 1, 2),
]

with Image.open(IMAGEN) as imagen:
    imagen = imagen.convert("RGB")

    ancho, alto = imagen.size

    if ancho % 2 != 0 or alto % 3 != 0:
        raise ValueError("La hoja no tiene una distribución 2x3 exacta.")

    ancho_celda = ancho // 2
    alto_celda = alto // 3

    for nombre, columna, fila in POSES:
        izquierda = columna * ancho_celda
        superior = fila * alto_celda

        caja = (
            izquierda,
            superior,
            izquierda + ancho_celda,
            superior + alto_celda,
        )

        recorte = imagen.crop(caja)
        destino = CARPETA / nombre

        recorte.save(
            destino,
            "WEBP",
            quality=92,
            method=6,
        )

        print(f"Creada: {nombre}")

print("Se han separado las seis poses correctamente.")
