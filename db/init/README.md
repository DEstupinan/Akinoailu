# Inicialización de la base de datos

PostgreSQL ejecuta los archivos SQL de esta carpeta en orden alfabético cuando inicializa un volumen de datos vacío. Todos los archivos de inicialización están directamente en esta carpeta; no se necesita un script auxiliar.

## Orden de ejecución

1. `001_esquema.sql`: tablas, claves e índices.
2. `002_catalogo.sql`: dominio, entidades y atributos.
3. `003_relaciones.sql`: relaciones positivas explícitas de cada entidad.
4. `004_reglas_inferencia.sql`: implicaciones positivas entre atributos.

## Modelo de razonamiento

- `entidad_atributo` almacena los atributos positivos registrados explícitamente para cada entidad.
- `reglas_inferencia` almacena implicaciones positivas `A → B`: cuando A es verdadero, B también lo es.
- Las implicaciones deben recorrerse de forma transitiva: un atributo inferido puede activar otras reglas.
- Para evaluar una pregunta, se consideran tanto los hechos explícitos como todos los atributos que puedan inferirse a partir de ellos.
- Se aplica el modelo de mundo cerrado después de la inferencia: si un atributo no está registrado ni puede inferirse, se considera falso.
- No se almacenan reglas negativas ni grupos de exclusión; la falsedad se obtiene del modelo de mundo cerrado.

Las relaciones explícitas se mantienen en forma mínima: si un hecho se deduce a partir de otros mediante las reglas positivas, no se duplica en `entidad_atributo`. La consulta debe calcular siempre el cierre transitivo antes de aplicar el mundo cerrado.

Los módulos contienen el estado inicial completo. No hay migraciones, parches, correcciones posteriores ni `ON CONFLICT DO NOTHING` para ocultar inconsistencias. Las relaciones repetidas se consolidan antes de la carga; las relaciones revisadas y descartadas no se insertan.

## Reinicialización local

`docker compose down` conserva el volumen y no vuelve a ejecutar estos archivos. Para reconstruir la base desde cero:

```bash
docker compose down -v
docker compose up -d
```

**Atención:** `docker compose down -v` elimina el volumen y todos los datos almacenados en la base de datos.
