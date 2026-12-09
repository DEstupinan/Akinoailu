# Inicialización de PostgreSQL

Los scripts de esta carpeta se ejecutan en orden alfabético al crear un volumen vacío.

## Orden de carga

1. `001_esquema.sql`: tablas, claves e índices.
2. `002_entidades.sql` y `003_atributos.sql`: catálogo base.
3. `004` a `007`: relaciones agrupadas por temática.
4. `008_finalizar_catalogo.sql`: normalización y secuencias.
5. `009_enriquecimiento_catalogo.sql`: auditorías y cobertura complementaria.
6. `010_relaciones_negativas.sql`: primer lote de negativas explícitas para entidades prioritarias.
7. `011_clasificaciones_generales.sql`: completa negativas de pares incompatibles definidos para el seed.
8. `012_clasificaciones_temporales_y_geograficas.sql`: completa negativas de nacimiento cuando existe un valor único.
9. `013_revision_catalogo_atributos.sql`: normaliza claves y preguntas y consolida conceptos redundantes.
10. `014_relaciones_negativas_prioridad_51_100.sql`: añade negativas de especie verificadas para la siguiente tanda de personajes y retira opuestos etarios que se habían inferido por cuota.
11. `015_apariencia_humanoide_y_cobertura_abierta.sql`: separa especie y apariencia humanoide y amplía las negativas verificadas a más de 300 personajes.
12. `016_negativas_personas_reales.sql`: completa `es_robot = FALSE` y `es_alienigena = FALSE` para todas las personas reales, sin excluir deidades ni seres sobrenaturales.
13. `017_negativas_personas_humanas.sql`: registra `es_animal_antropomorfico = FALSE` para perfiles clasificados como persona real y humano.

## Catálogo de atributos

Consultar `db/ATRIBUTOS.md` para las convenciones de claves, redacción y distinción entre nacimiento, procedencia e identidad geográfica.

## Modelo abierto

- `valor = TRUE`: el personaje SÍ posee el atributo.
- `valor = FALSE`: el personaje NO posee el atributo.
- Sin relación: el valor es DESCONOCIDO.
- Al responder SÍ, solo se descartan personajes con `FALSE` explícito; al responder NO, solo se descartan personajes con `TRUE` explícito. Los desconocidos permanecen como candidatos.

La ausencia de relación nunca se debe interpretar como una respuesta negativa. Los scripts de seed registran únicamente los valores que se conocen.

## Bases existentes

Ejecutar las migraciones en orden desde la raíz del repositorio:

```bash
psql -h localhost -p 5433 -U akinoailu_app -d akinoailu_db -v ON_ERROR_STOP=1 -f db/migrations/001_modelo_abierto.sql
psql -h localhost -p 5433 -U akinoailu_app -d akinoailu_db -v ON_ERROR_STOP=1 -f db/migrations/002_eliminar_cerrado.sql
psql -h localhost -p 5433 -U akinoailu_app -d akinoailu_db -v ON_ERROR_STOP=1 -f db/migrations/003_relaciones_negativas.sql
psql -h localhost -p 5433 -U akinoailu_app -d akinoailu_db -v ON_ERROR_STOP=1 -f db/migrations/004_clasificaciones_generales.sql
psql -h localhost -p 5433 -U akinoailu_app -d akinoailu_db -v ON_ERROR_STOP=1 -f db/migrations/005_relaciones_temporales_geograficas.sql
psql -h localhost -p 5433 -U akinoailu_app -d akinoailu_db -v ON_ERROR_STOP=1 -f db/migrations/006_revision_catalogo_atributos.sql
psql -h localhost -p 5433 -U akinoailu_app -d akinoailu_db -v ON_ERROR_STOP=1 -f db/migrations/007_relaciones_negativas_prioridad_51_100.sql
psql -h localhost -p 5433 -U akinoailu_app -d akinoailu_db -v ON_ERROR_STOP=1 -f db/migrations/008_apariencia_humanoide_y_cobertura_abierta.sql
psql -h localhost -p 5433 -U akinoailu_app -d akinoailu_db -v ON_ERROR_STOP=1 -f db/migrations/009_negativas_personas_reales.sql
psql -h localhost -p 5433 -U akinoailu_app -d akinoailu_db -v ON_ERROR_STOP=1 -f db/migrations/010_negativas_personas_humanas_no_antropomorficas.sql
```

Haz una copia de seguridad antes de migrar datos importantes. Ajusta las credenciales a tu configuración. Los scripts de inicialización no se vuelven a ejecutar sobre un volumen existente; no elimines el volumen para aplicar estas migraciones.

La revisión del catálogo es una migración puntual. No crea triggers ni reglas automáticas para futuras escrituras.

## Auditorías

`db/auditorias/002_cobertura_perfiles_modelo_abierto.sql` es una consulta de solo lectura para conocer la cobertura real, localizar perfiles con únicamente relaciones positivas y seleccionar la siguiente tanda de 300 personajes.
