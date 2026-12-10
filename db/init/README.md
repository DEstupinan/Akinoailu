# Inicialización de la base de datos

PostgreSQL ejecuta `000_inicializar.sh` al crear un volumen vacío. El inicializador carga los tres módulos SQL dentro de una única transacción y aborta ante el primer error.

## Estructura

- `000_inicializar.sh`: punto de entrada único para Docker.
- `sql/001_esquema.sql`: tablas, claves e índices.
- `sql/002_catalogo.sql`: dominio, entidades, atributos y secuencias.
- `sql/003_relaciones.sql`: relaciones positivas definitivas.

Los módulos contienen el estado inicial completo. No hay migraciones, parches, correcciones posteriores ni `ON CONFLICT DO NOTHING` para ocultar inconsistencias. Las relaciones repetidas se consolidan antes de la carga; las relaciones revisadas y descartadas no se insertan.

## Reinicialización local

`docker compose down` conserva el volumen, por lo que no vuelve a ejecutar el inicializador. Para reconstruir la base desde cero:

```bash
docker compose down -v
docker compose up -d
```

**Atención:** `docker compose down -v` elimina el volumen y todos los datos de la base de datos.
