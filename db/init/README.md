# Inicialización de la base de datos

PostgreSQL ejecuta estos archivos en orden alfabético al crear un volumen vacío. Los módulos agrupan los scripts históricos por responsabilidad; dentro de cada módulo se conserva el orden original y se indica el archivo de procedencia.

## Orden de ejecución

1. `001_esquema_akinoailu_actualizado.sql`: estructura, claves e índices.
2. `002_entidades.sql`: catálogo de entidades.
3. `003_atributos.sql`: atributos y preguntas.
4. `004` a `011`: relaciones temáticas.
5. `012_finalizar_catalogo.sql`: normalización final y sincronización de secuencias.
6. `005_enriquecimiento_popularidad_90_76.sql`: enriquecimiento y auditorías de popularidad 90–76.
7. `006_enriquecimiento_popularidad_75_68.sql`: enriquecimiento de popularidad 75–68.
8. `007_enriquecimiento_popularidad_67_60.sql`: enriquecimiento de popularidad 67–60.
9. `008_enriquecimiento_popularidad_59_52.sql`: enriquecimiento de popularidad 59–52.
10. `009_cierre_y_cobertura_global.sql`: popularidad 51–50 y barridos de cobertura global.

Los módulos de enriquecimiento contienen los bloques SQL originales concatenados, con comentarios que identifican su archivo de origen. La consolidación es organizativa: no modifica intencionalmente las sentencias, los datos ni sus criterios.

## Criterios de datos

- Relación presente = Sí; ausencia de relación = No.
- Solo se incorporan relaciones afirmativas respaldadas; no se inventan respuestas negativas.
- Se conservan las cláusulas de idempotencia originales.
- La sincronización de secuencias permanece en el paso final del catálogo.

**Importante:** PostgreSQL solo ejecuta `docker-entrypoint-initdb.d` cuando el volumen está vacío. Para aplicar esta inicialización en una base nueva, crea un volumen vacío. No elimines un volumen que contenga datos que quieras conservar.
