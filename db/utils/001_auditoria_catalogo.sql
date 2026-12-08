-- ============================================================
-- Auditoría de cobertura e información del catálogo Akinoailu
-- Dominio: Personajes
--
-- Solo lectura. No modifica tablas ni relaciones.
-- Ejecutar con:
--   docker compose exec db psql -U "$POSTGRES_USER" -d "$POSTGRES_DB" -f /ruta/al/archivo
-- ============================================================

-- 1. Resumen general de cobertura.
WITH dominio AS (
    SELECT id FROM dominios WHERE lower(nombre) = 'personajes'
),
cobertura AS (
    SELECT e.id, e.nombre, e.categoria, COUNT(ea.atributo_id)::int AS atributos
    FROM entidades e
    JOIN dominio d ON d.id = e.dominio_id
    LEFT JOIN entidad_atributo ea ON ea.entidad_id = e.id
    GROUP BY e.id, e.nombre, e.categoria
)
SELECT
    COUNT(*) AS entidades,
    (SELECT COUNT(*) FROM atributos a JOIN dominio d ON d.id = a.dominio_id) AS atributos_disponibles,
    (SELECT COUNT(*) FROM entidad_atributo ea
     JOIN entidades e ON e.id = ea.entidad_id
     JOIN dominio d ON d.id = e.dominio_id) AS relaciones,
    ROUND(AVG(atributos), 2) AS promedio_atributos,
    MIN(atributos) AS minimo,
    MAX(atributos) AS maximo,
    COUNT(*) FILTER (WHERE atributos < 10) AS entidades_menos_de_10,
    COUNT(*) FILTER (WHERE atributos < 15) AS entidades_menos_de_15,
    COUNT(*) FILTER (WHERE atributos BETWEEN 15 AND 30) AS entidades_entre_15_y_30,
    COUNT(*) FILTER (WHERE atributos > 30) AS entidades_mas_de_30
FROM cobertura;

-- 2. Distribución de entidades por cantidad de atributos.
WITH dominio AS (
    SELECT id FROM dominios WHERE lower(nombre) = 'personajes'
),
cobertura AS (
    SELECT e.id, COUNT(ea.atributo_id)::int AS atributos
    FROM entidades e
    JOIN dominio d ON d.id = e.dominio_id
    LEFT JOIN entidad_atributo ea ON ea.entidad_id = e.id
    GROUP BY e.id
)
SELECT atributos, COUNT(*) AS entidades
FROM cobertura
GROUP BY atributos
ORDER BY atributos;

-- 3. Entidades prioritarias para enriquecer (menos de 15 relaciones).
WITH dominio AS (
    SELECT id FROM dominios WHERE lower(nombre) = 'personajes'
)
SELECT e.id, e.nombre, e.categoria, COUNT(ea.atributo_id)::int AS atributos
FROM entidades e
JOIN dominio d ON d.id = e.dominio_id
LEFT JOIN entidad_atributo ea ON ea.entidad_id = e.id
GROUP BY e.id, e.nombre, e.categoria
HAVING COUNT(ea.atributo_id) < 15
ORDER BY atributos ASC, e.popularidad DESC, e.nombre;

-- 4. Alcance de cada atributo en el catálogo.
-- Los porcentajes permiten distinguir atributos generales, intermedios
-- y específicos. El alcance se recalcula sobre el dominio completo.
WITH dominio AS (
    SELECT id FROM dominios WHERE lower(nombre) = 'personajes'
),
total AS (
    SELECT COUNT(*)::numeric AS n
    FROM entidades e JOIN dominio d ON d.id = e.dominio_id
),
soporte AS (
    SELECT a.id, a.nombre, a.pregunta, COUNT(ea.entidad_id)::int AS entidades
    FROM atributos a
    JOIN dominio d ON d.id = a.dominio_id
    LEFT JOIN entidad_atributo ea ON ea.atributo_id = a.id
    GROUP BY a.id, a.nombre, a.pregunta
)
SELECT
    s.id, s.nombre, s.pregunta, s.entidades,
    ROUND(100 * s.entidades / NULLIF(t.n, 0), 2) AS porcentaje,
    CASE
        WHEN s.entidades = 0 THEN 'sin uso'
        WHEN 100 * s.entidades / NULLIF(t.n, 0) >= 30 THEN 'amplio'
        WHEN 100 * s.entidades / NULLIF(t.n, 0) >= 5 THEN 'intermedio'
        WHEN 100 * s.entidades / NULLIF(t.n, 0) >= 1 THEN 'especifico'
        ELSE 'muy especifico'
    END AS alcance
FROM soporte s
CROSS JOIN total t
ORDER BY s.entidades DESC, s.nombre;

-- 5. Cobertura media por categoría.
WITH dominio AS (
    SELECT id FROM dominios WHERE lower(nombre) = 'personajes'
),
cobertura AS (
    SELECT e.id, e.categoria, COUNT(ea.atributo_id)::int AS atributos
    FROM entidades e
    JOIN dominio d ON d.id = e.dominio_id
    LEFT JOIN entidad_atributo ea ON ea.entidad_id = e.id
    GROUP BY e.id, e.categoria
)
SELECT
    categoria,
    COUNT(*) AS entidades,
    ROUND(AVG(atributos), 2) AS promedio_atributos,
    COUNT(*) FILTER (WHERE atributos < 10) AS menos_de_10,
    COUNT(*) FILTER (WHERE atributos < 15) AS menos_de_15
FROM cobertura
GROUP BY categoria
ORDER BY promedio_atributos ASC, entidades DESC;
