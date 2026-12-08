# Inicialización de la base de datos

Los archivos SQL de esta carpeta se ejecutan automáticamente por orden alfabético cuando PostgreSQL inicializa un volumen de datos vacío.

Orden de carga:

1. `001_esquema_akinoailu_actualizado.sql`: crea tablas, claves e índices.
2. `002_entidades.sql`: inserta las 2.350 entidades.
3. `003_atributos.sql`: inserta los 548 atributos.
4. `004` a `011`: cargan las relaciones por temática.
5. `012_actualizar_secuencias.sql`: sincroniza las secuencias después de insertar IDs explícitos.
6. `013_enriquecimiento_01_personajes_baja_cobertura.sql`: añade relaciones afirmativas verificadas para personajes con baja cobertura.
7. `014_enriquecimiento_02_franquicias_principales.sql`: amplía perfiles de personajes de Naruto, Dragon Ball y One Piece con relaciones afirmativas nuevas.
8. `015_enriquecimiento_03_videojuegos_animacion.sql`: amplía perfiles de personajes de videojuegos y animación con relaciones afirmativas nuevas.

Los IDs originales se conservan. Las relaciones usan `ON CONFLICT DO NOTHING`.

**Importante:** PostgreSQL solo ejecuta los scripts de `docker-entrypoint-initdb.d` al crear un volumen vacío. Un volumen existente no vuelve a ejecutar los archivos al hacer `docker compose up`.
