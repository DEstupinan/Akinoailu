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
9. `016_normalizacion_atributos.sql`: consolida preguntas redundantes, normaliza Hungry Days y corrige la cobertura Disney/Disney-Pixar.

Los IDs originales se conservan. Las relaciones usan `ON CONFLICT DO NOTHING`.

**Importante:** PostgreSQL solo ejecuta los scripts de `docker-entrypoint-initdb.d` al crear un volumen vacío. Un volumen existente no vuelve a ejecutar los archivos al hacer `docker compose up`.


## Normalización del catálogo

La migración `016` conserva los IDs de los atributos que permanecen y elimina, mediante las claves foráneas existentes, cuatro atributos redundantes: `trabaja_en_filosofia` (16/16 coincidencias con `es_filosofo`), una de las dos preguntas de Hungry Days (mismos tres personajes), la pregunta específica de The Witcher 3 (mismos tres personajes que la franquicia) y la etiqueta Disney duplicada.

La clasificación Disney se consolida en `aparece_en_disney` (75 personajes) y `aparece_en_disney_o_pixar` (83 personajes). La segunda incluye a todos los personajes Disney y los personajes Pixar ya registrados. La migración valida estos totales y revierte la transacción si no coinciden.

Los atributos de origen geográfico y música no se fusionan en esta migración: sus conjuntos presentan diferencias que requieren una definición semántica y revisión de datos, no una eliminación automática. Se conserva la distinción entre fama en internet y creación de contenido; además, se completa la relación de Charli D’Amelio como creadora, respaldada por la fuente oficial de TikTok.

**Volúmenes existentes:** los scripts de inicialización no se vuelven a ejecutar al hacer `docker compose up` sobre un volumen ya creado. Para una base existente, aplicar `016_normalizacion_atributos.sql` manualmente una sola vez; para una inicialización desde cero, el archivo se ejecuta después de `015` por orden alfabético.
