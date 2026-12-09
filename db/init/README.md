# Inicialización de PostgreSQL

Los scripts de esta carpeta se ejecutan en orden alfabético al crear un volumen vacío.

## Orden de carga

1. `001_esquema_akinoailu_actualizado.sql`: tablas, claves e índices.
2. `002_entidades.sql` y `003_atributos.sql`: catálogo base.
3. `004` a `007`: relaciones agrupadas por temática.
4. `008_finalizar_catalogo.sql`: normalización y secuencias.
5. `009_enriquecimiento_catalogo.sql`: auditorías y cobertura complementaria.
6. `010_relaciones_negativas.sql`: primer lote de 350 negativas explícitas para las entidades 1–50.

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
```

Ajusta las credenciales a tu configuración y haz una copia de seguridad antes de migrar datos importantes. Los scripts de inicialización no se vuelven a ejecutar sobre un volumen existente; no elimines el volumen para aplicar estas migraciones.
