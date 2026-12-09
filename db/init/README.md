# Inicialización de PostgreSQL

Los scripts de esta carpeta se ejecutan en orden alfabético al crear un volumen vacío.

## Orden de carga

1. `001_esquema_akinoailu_actualizado.sql`: tablas, claves e índices.
2. `002_entidades.sql` y `003_atributos.sql`: catálogo base.
3. `004` a `007`: relaciones agrupadas por temática.
4. `008_finalizar_catalogo.sql`: normalización y secuencias.
5. `009_enriquecimiento_catalogo.sql`: auditorías y cobertura complementaria.
6. `010_relaciones_negativas.sql`: primer lote de negativas explícitas para las entidades prioritarias 1–50.
7. `011_clasificaciones_generales.sql`: completa negativas para pares incompatibles (real/ficticio, género y humano/animal) cuando existe un lado positivo verificado.
8. `012_clasificaciones_temporales_y_geograficas.sql`: genera negativas de siglo y país de nacimiento cuando existe una única clasificación positiva.

## Modelo abierto

- `valor = TRUE`: el personaje SÍ posee el atributo.
- `valor = FALSE`: el personaje NO posee el atributo.
- Sin relación: el valor es DESCONOCIDO.

No existen atributos cerrados. Las relaciones históricas se cargan con `DEFAULT TRUE` para preservar su significado afirmativo. Toda nueva relación negativa debe indicar explícitamente `valor = FALSE`.

## Bases existentes

Ejecutar las migraciones en orden desde la raíz del repositorio:

```bash
psql -h localhost -p 5433 -U akinoailu_app -d akinoailu_db -v ON_ERROR_STOP=1 -f db/migrations/001_modelo_abierto.sql
psql -h localhost -p 5433 -U akinoailu_app -d akinoailu_db -v ON_ERROR_STOP=1 -f db/migrations/002_eliminar_cerrado.sql
psql -h localhost -p 5433 -U akinoailu_app -d akinoailu_db -v ON_ERROR_STOP=1 -f db/migrations/003_relaciones_negativas.sql
psql -h localhost -p 5433 -U akinoailu_app -d akinoailu_db -v ON_ERROR_STOP=1 -f db/migrations/004_clasificaciones_generales.sql
psql -h localhost -p 5433 -U akinoailu_app -d akinoailu_db -v ON_ERROR_STOP=1 -f db/migrations/005_clasificaciones_generales_ampliadas.sql
psql -h localhost -p 5433 -U akinoailu_app -d akinoailu_db -v ON_ERROR_STOP=1 -f db/migrations/006_relaciones_temporales_geograficas.sql
```

Ajusta las credenciales a tu configuración y haz una copia de seguridad antes de migrar datos importantes. Los scripts de inicialización no se vuelven a ejecutar sobre un volumen existente; no elimines el volumen para aplicar estas migraciones.


## Cobertura de clasificaciones generales

La carga añade el valor incompatible como FALSE para persona real/ficticio, masculino/femenino y humano/animal cuando uno de los lados tiene un TRUE verificado. No fuerza valores cuando ambos lados son desconocidos. Adulto/menor se mantiene fuera de esta inferencia por sus casos temporales.

Las clasificaciones de siglo y país de nacimiento se completan únicamente cuando existe exactamente un valor positivo. Las entidades con países contradictorios y las nacidas en Puerto Rico se dejan sin inferencias geográficas. No se generan negativas automáticas para formatos, franquicias, roles narrativos ni profesiones que pueden solaparse.
