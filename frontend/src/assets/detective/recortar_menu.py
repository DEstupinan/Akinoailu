
from pathlib import Path
from PIL import Image

CARPETA = Path(__file__).resolve().parent

ORIGEN = CARPETA / "referencia-entorno.webp"
DESTINO = CARPETA / "menu-detective.webp"

with Image.open(ORIGEN) as imagen:
    imagen = imagen.convert("RGB")

    ancho, alto = imagen.size

    # Conservamos el detective y su entorno,
    # excluyendo los textos y botones del diseño original.
    limite_derecho = round(ancho * 0.615)

    recorte = imagen.crop(
        (0, 0, limite_derecho, alto)
    )

    recorte.save(
        DESTINO,
        "WEBP",
        quality=94,
        method=6,
    )

    print(f"Imagen original: {ancho}x{alto}")
    print(f"Imagen recortada: {recorte.width}x{recorte.height}")
    print(f"Guardada en: {DESTINO}")
