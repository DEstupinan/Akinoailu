-- ============================================================
-- 002_auditoria_solapamiento_atributos.sql
-- Auditoría de redundancia y contradicciones del catálogo.
--
-- Solo lectura. No modifica atributos ni relaciones.
-- Ejecutar después de inicializar la base de datos.
--
-- La similitud estadística no implica por sí sola que dos preguntas
-- deban fusionarse: revisar también su significado y contexto.
-- ============================================================

-- 1. Pares de atributos con alta coincidencia entre entidades.
-- Jaccard alto: ambos atributos se asignan a casi las mismas entidades.
-- Contención alta: el conjunto menor está casi incluido en el mayor.
WITH dominio AS (
    SELECT id
    FROM dominios
    WHERE lower(nombre) = 'personajes'
),
soporte AS (
    SELECT
        a.id,
        a.nombre,
        a.pregunta,
        COUNT(DISTINCT ea.entidad_id)::int AS entidades
    FROM atributos a
    JOIN dominio d ON d.id = a.dominio_id
    LEFT JOIN entidad_atributo ea ON ea.atributo_id = a.id
    GROUP BY a.id, a.nombre, a.pregunta
),
intersecciones AS (
    SELECT
        ea1.atributo_id AS atributo_a,
        ea2.atributo_id AS atributo_b,
        COUNT(DISTINCT ea1.entidad_id)::int AS entidades_compartidas
    FROM entidad_atributo ea1
    JOIN entidad_atributo ea2
      ON ea2.entidad_id = ea1.entidad_id
     AND ea1.atributo_id < ea2.atributo_id
    GROUP BY ea1.atributo_id, ea2.atributo_id
),
metricas AS (
    SELECT
        a.id AS id_a,
        a.nombre AS atributo_a,
        a.pregunta AS pregunta_a,
        a.entidades AS soporte_a,
        b.id AS id_b,
        b.nombre AS atributo_b,
        b.pregunta AS pregunta_b,
        b.entidades AS soporte_b,
        i.entidades_compartidas,
        ROUND(
            i.entidades_compartidas::numeric
            / NULLIF(a.entidades + b.entidades - i.entidades_compartidas, 0),
            3
        ) AS indice_jaccard,
        ROUND(
            i.entidades_compartidas::numeric
            / NULLIF(LEAST(a.entidades, b.entidades), 0),
            3
        ) AS contencion
    FROM intersecciones i
    JOIN soporte a ON a.id = i.atributo_a
    JOIN soporte b ON b.id = i.atributo_b
)
SELECT
    *,
    CASE
        WHEN contencion >= 0.95 THEN 'casi contenido'
        ELSE 'alta coincidencia'
    END AS tipo_solapamiento
FROM metricas
WHERE soporte_a >= 3
  AND soporte_b >= 3
  AND (indice_jaccard >= 0.70 OR contencion >= 0.95)
ORDER BY indice_jaccard DESC, contencion DESC, soporte_a DESC;

-- 2. Revisión de pares que deberían ser mutuamente excluyentes.
-- Un resultado mayor que cero requiere revisar las entidades afectadas.
WITH dominio AS (
    SELECT id
    FROM dominios
    WHERE lower(nombre) = 'personajes'
),
pares_exclusivos (atributo_a, atributo_b) AS (
    VALUES
        ('es_persona_real', 'es_personaje_ficticio'),
        ('es_masculino', 'es_femenino'),
        ('es_adulto', 'es_menor'),
        ('es_animal', 'es_humano'),
        ('esta_vivo', 'es_muerto_o_espiritu')
)
SELECT
    p.atributo_a,
    p.atributo_b,
    COUNT(DISTINCT ea1.entidad_id)::int AS entidades_en_conflicto,
    ARRAY_AGG(DISTINCT e.nombre)
        FILTER (WHERE e.id IS NOT NULL) AS entidades
FROM pares_exclusivos p
JOIN atributos a
  ON a.nombre = p.atributo_a
JOIN dominio d ON d.id = a.dominio_id
JOIN atributos b
  ON b.nombre = p.atributo_b
 AND b.dominio_id = d.id
LEFT JOIN entidad_atributo ea1 ON ea1.atributo_id = a.id
LEFT JOIN entidad_atributo ea2
  ON ea2.atributo_id = b.id
 AND ea2.entidad_id = ea1.entidad_id
LEFT JOIN entidades e ON e.id = ea1.entidad_id
WHERE ea2.entidad_id IS NOT NULL
GROUP BY p.atributo_a, p.atributo_b
ORDER BY entidades_en_conflicto DESC, p.atributo_a;
