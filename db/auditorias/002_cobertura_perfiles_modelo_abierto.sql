-- ============================================================
-- 002_cobertura_perfiles_modelo_abierto.sql
-- Auditoría de cobertura real del modelo abierto.
--
-- Solo lectura: no inserta, actualiza ni elimina relaciones.
-- Ejecutar después de cargar el seed o aplicar las migraciones.
--
-- El orden de entidad_id conserva el orden del catálogo original.
-- Se usa como criterio de desempate, no como una columna formal
-- de popularidad (el esquema actual no almacena popularidad).
--
-- Resultados:
-- 1. Resumen global: perfiles sin datos, solo positivos, solo
--    negativos o con ambos valores.
-- 2. Distribución de cobertura por perfil.
-- 3. Próxima tanda de 300 personajes desde el ID 101. Prioriza
--    perfiles sin datos, después los que solo tienen positivos
--    y finalmente los de menor cobertura; desempata por ID.
-- 4. Cobertura por atributo para localizar preguntas poco usadas.
-- ============================================================

\\pset pager off
\\echo '=== 1. Resumen global de cobertura ==='

WITH dominio AS (
    SELECT id
    FROM dominios
    WHERE lower(nombre) = 'personajes'
),
total_atributos AS (
    SELECT COUNT(*)::INT AS total
    FROM atributos a
    JOIN dominio d ON d.id = a.dominio_id
),
perfiles AS (
    SELECT
        e.id,
        e.nombre,
        COUNT(ea.atributo_id)::INT AS conocidas,
        COUNT(ea.atributo_id) FILTER (WHERE ea.valor IS TRUE)::INT AS afirmativas,
        COUNT(ea.atributo_id) FILTER (WHERE ea.valor IS FALSE)::INT AS negativas
    FROM entidades e
    JOIN dominio d ON d.id = e.dominio_id
    LEFT JOIN entidad_atributo ea ON ea.entidad_id = e.id
    LEFT JOIN atributos a
        ON a.id = ea.atributo_id
       AND a.dominio_id = d.id
    GROUP BY e.id, e.nombre
)
SELECT
    COUNT(*) AS personajes,
    (SELECT total FROM total_atributos) AS atributos_disponibles,
    COALESCE(SUM(conocidas), 0) AS relaciones_conocidas,
    COALESCE(SUM(afirmativas), 0) AS relaciones_true,
    COALESCE(SUM(negativas), 0) AS relaciones_false,
    COUNT(*) FILTER (WHERE conocidas = 0) AS sin_relaciones,
    COUNT(*) FILTER (WHERE conocidas > 0 AND negativas = 0) AS solo_positivas,
    COUNT(*) FILTER (WHERE conocidas > 0 AND afirmativas = 0) AS solo_negativas,
    COUNT(*) FILTER (WHERE afirmativas > 0 AND negativas > 0) AS con_true_y_false,
    ROUND(AVG(conocidas)::NUMERIC, 2) AS media_relaciones_por_personaje
FROM perfiles;

\\echo '=== 2. Distribución de cobertura por personaje ==='

WITH dominio AS (
    SELECT id FROM dominios WHERE lower(nombre) = 'personajes'
),
perfiles AS (
    SELECT
        e.id,
        COUNT(ea.atributo_id)::INT AS conocidas,
        COUNT(ea.atributo_id) FILTER (WHERE ea.valor IS TRUE)::INT AS afirmativas,
        COUNT(ea.atributo_id) FILTER (WHERE ea.valor IS FALSE)::INT AS negativas
    FROM entidades e
    JOIN dominio d ON d.id = e.dominio_id
    LEFT JOIN entidad_atributo ea ON ea.entidad_id = e.id
    LEFT JOIN atributos a
        ON a.id = ea.atributo_id
       AND a.dominio_id = d.id
    GROUP BY e.id
)
SELECT
    CASE
        WHEN conocidas = 0 THEN '0: sin relaciones'
        WHEN conocidas <= 2 THEN '1-2: cobertura mínima'
        WHEN conocidas <= 5 THEN '3-5: cobertura baja'
        WHEN conocidas <= 10 THEN '6-10: cobertura media'
        ELSE '11+: cobertura alta'
    END AS nivel_cobertura,
    COUNT(*) AS personajes,
    COUNT(*) FILTER (WHERE conocidas > 0 AND negativas = 0) AS solo_positivas
FROM perfiles
GROUP BY 1
ORDER BY MIN(conocidas), nivel_cobertura;

\\echo '=== 3. Próxima tanda: 300 perfiles desde el ID 101 ==='
\\echo 'Prioridad: sin relaciones > solo positivas > cobertura baja > resto; desempate por ID.'

WITH dominio AS (
    SELECT id FROM dominios WHERE lower(nombre) = 'personajes'
),
total_atributos AS (
    SELECT COUNT(*)::INT AS total
    FROM atributos a
    JOIN dominio d ON d.id = a.dominio_id
),
perfiles AS (
    SELECT
        e.id,
        e.nombre,
        COUNT(ea.atributo_id)::INT AS conocidas,
        COUNT(ea.atributo_id) FILTER (WHERE ea.valor IS TRUE)::INT AS afirmativas,
        COUNT(ea.atributo_id) FILTER (WHERE ea.valor IS FALSE)::INT AS negativas
    FROM entidades e
    JOIN dominio d ON d.id = e.dominio_id
    LEFT JOIN entidad_atributo ea ON ea.entidad_id = e.id
    LEFT JOIN atributos a
        ON a.id = ea.atributo_id
       AND a.dominio_id = d.id
    GROUP BY e.id, e.nombre
)
SELECT
    p.id,
    p.nombre,
    p.conocidas AS relaciones_conocidas,
    p.afirmativas AS relaciones_true,
    p.negativas AS relaciones_false,
    ta.total - p.conocidas AS atributos_desconocidos,
    CASE
        WHEN p.conocidas = 0 THEN 'sin relaciones'
        WHEN p.negativas = 0 THEN 'solo positivas'
        WHEN p.conocidas <= 5 THEN 'cobertura baja'
        ELSE 'revisión general'
    END AS motivo_prioridad
FROM perfiles p
CROSS JOIN total_atributos ta
WHERE p.id > 100
ORDER BY
    CASE
        WHEN p.conocidas = 0 THEN 0
        WHEN p.conocidas > 0 AND p.negativas = 0 THEN 1
        WHEN p.conocidas <= 5 THEN 2
        ELSE 3
    END,
    p.id
LIMIT 300;

\\echo '=== 4. Cobertura por atributo ==='
\\echo 'Una cobertura baja no implica que el atributo sea inútil; sirve para detectar preguntas que necesitan auditoría.'

WITH dominio AS (
    SELECT id FROM dominios WHERE lower(nombre) = 'personajes'
),
total_personajes AS (
    SELECT COUNT(*)::INT AS total
    FROM entidades e
    JOIN dominio d ON d.id = e.dominio_id
)
SELECT
    a.id,
    a.nombre AS clave,
    a.pregunta,
    COUNT(ea.entidad_id)::INT AS relaciones_conocidas,
    COUNT(ea.entidad_id) FILTER (WHERE ea.valor IS TRUE)::INT AS respuestas_true,
    COUNT(ea.entidad_id) FILTER (WHERE ea.valor IS FALSE)::INT AS respuestas_false,
    tp.total - COUNT(ea.entidad_id)::INT AS desconocidas,
    ROUND(
        100.0 * COUNT(ea.entidad_id)::NUMERIC / NULLIF(tp.total, 0),
        2
    ) AS porcentaje_cobertura
FROM atributos a
JOIN dominio d ON d.id = a.dominio_id
CROSS JOIN total_personajes tp
LEFT JOIN entidad_atributo ea ON ea.atributo_id = a.id
GROUP BY a.id, a.nombre, a.pregunta, tp.total
ORDER BY porcentaje_cobertura ASC, a.id;
