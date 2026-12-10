# Inicialización de la base de datos

PostgreSQL ejecuta los archivos SQL de esta carpeta en orden alfabético cuando inicializa un volumen de datos vacío. Todos los archivos de inicialización están directamente en esta carpeta; no se necesita un script auxiliar.

## Orden de ejecución

1. `001_esquema.sql`: tablas, restricciones, índices y validación de exclusión mutua.
2. `002_catalogo.sql`: dominio, entidades, grupos de exclusión y atributos.
3. `003_relaciones.sql`: relaciones positivas definitivas.
4. `004_reglas_inferencia.sql`: implicaciones directas entre atributos.

## Modelo

- `atributos.grupo_id` identifica un conjunto de atributos mutuamente excluyentes. Una entidad no puede tener dos relaciones positivas dentro del mismo grupo.
- Un grupo no obliga a que alguna opción sea verdadera; si no hay información, todas pueden permanecer ausentes.
- País/territorio, continente, siglo, identidad de género y estado de vida son grupos independientes.
- Las regiones continentales forman un grupo de siete continentes. El Caribe es una subregión que implica Norteamérica, por lo que no se incluye en ese grupo.
- País y continente no son excluyentes entre sí: una regla de inferencia conecta cada país inequívoco con su continente.
- Rusia y Turquía no tienen regla automática de continente porque son países transcontinentales.
- `reglas_inferencia` almacena A → B: si A es verdadero, B también lo es. Las implicaciones encadenadas se obtienen recorriendo la tabla.

## Reinicialización local

`docker compose down` conserva el volumen y no vuelve a ejecutar estos archivos. Para reconstruir la base desde cero:

```bash
docker compose down -v
docker compose up -d
```

**Atención:** `docker compose down -v` elimina el volumen y todos los datos almacenados en la base de datos.
