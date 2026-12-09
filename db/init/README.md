# Inicialización de la base de datos

PostgreSQL ejecuta estos archivos en orden alfabético cuando se crea un volumen vacío. Los módulos agrupan los scripts por responsabilidad y preservan los IDs del catálogo.

## Orden de ejecución

1. `001_esquema_akinoailu_actualizado.sql`: estructura, claves e índices.
2. `002_entidades.sql`: catálogo de entidades.
3. `003_atributos.sql`: atributos y preguntas.
4. `004` a `011`: relaciones temáticas.
5. `012_finalizar_catalogo.sql`: normalización final y sincronización de secuencias.
6. `013` a `017`: auditorías históricas de cobertura y enriquecimiento del catálogo.

Los nombres de los últimos scripts conservan referencias a los niveles de popularidad usados durante la curación histórica de datos. No requieren ni mantienen una columna `popularidad` en el esquema.

## Modelo de conocimiento abierto

El catálogo utiliza tres estados por combinación de entidad y atributo:

- **Sí:** existe una fila en `entidad_atributo` con `valor = TRUE`.
- **No:** existe una fila en `entidad_atributo` con `valor = FALSE`.
- **Desconocido:** no existe una fila y el atributo tiene `cerrado = FALSE`.

El campo `atributos.cerrado` permite declarar que un atributo tiene cobertura exhaustiva:

- `cerrado = FALSE` (valor predeterminado): la ausencia de relación significa DESCONOCIDO.
- `cerrado = TRUE`: la ausencia de relación puede interpretarse como NO.

Marcar un atributo como cerrado solo debe hacerse cuando se haya verificado su valor para todo el conjunto de entidades relevante. De lo contrario, se convertirían omisiones de información en respuestas negativas incorrectas.

Las relaciones existentes en el catálogo representan asociaciones afirmativas. Por eso, `entidad_atributo.valor` tiene `DEFAULT TRUE`: los INSERT históricos que especifican `(atributo_id, entidad_id)` conservan su significado como SÍ. Las relaciones negativas nuevas deben insertar explícitamente `valor = FALSE`.

## Entidades

La tabla `entidades` conserva únicamente:
- `id`
- `dominio_id`
- `nombre`

Se eliminaron `categoria` y `popularidad`. La clasificación manual es redundante con el sistema de atributos y la popularidad no participa en el motor. Los IDs originales de las entidades se conservan en el seed.

## Aplicar a una base de datos existente

Los scripts de `db/init/` solo se ejecutan automáticamente cuando PostgreSQL inicializa un volumen vacío. **No elimines el volumen para aplicar esta migración.**

Para actualizar una base ya existente, desde la raíz del repositorio ejecuta:

```bash
psql -h localhost -p 5433 -U akinoailu_app -d akinoailu_db \
  -v ON_ERROR_STOP=1 \
  -f db/migrations/001_modelo_abierto.sql
```

Ajusta usuario, puerto y nombre de base de datos si tu archivo `.env` utiliza otros valores. La migración:
- Elimina `entidades.categoria` y `entidades.popularidad`.
- Añade `atributos.cerrado`, inicialmente `FALSE` para todos los atributos existentes.
- Añade `entidad_atributo.valor`, inicializando en `TRUE` todas las relaciones existentes.
- Se ejecuta dentro de una transacción y puede repetirse sin volver a transformar datos.

Haz una copia de seguridad antes de aplicarla en una base con datos importantes.

## Estado de integración

Esta etapa modifica exclusivamente el esquema, los scripts de inicialización y la migración SQL. El adaptador Prolog todavía debe actualizarse para interpretar `valor` y `cerrado`; hasta completar esa etapa, el motor actual seguirá aplicando su lógica anterior de mundo cerrado aunque la base ya almacene los nuevos campos.

Para una instalación nueva, `docker compose up` creará el esquema actualizado automáticamente, pero el backend también deberá actualizarse antes de que el juego aproveche el modelo abierto.
