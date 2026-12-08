-- ============================================================
-- 003_auditoria_revision_pendiente.sql
-- Diferencias semánticas que requieren revisión antes de fusionar
-- o eliminar atributos.
--
-- Solo lectura. No modifica atributos ni relaciones.
-- ============================================================

-- 1. Origen frente a lugar de nacimiento.
-- No son conceptos equivalentes: esta consulta muestra exactamente
-- qué entidades están en un conjunto y no en el otro.
WITH pares (atributo_origen, atributo_nacimiento) AS (
    VALUES
        ('es_de_origen_estadounidense', 'nacio_en_estados_unidos'),
        ('es_de_origen_europeo', 'nacio_en_europa'),
        ('es_de_origen_africano', 'nacio_en_africa'),
        ('es_de_origen_asiatico', 'nacio_en_asia_u_oriente_medio'),
        ('es_de_origen_latinoamericano', 'nacio_en_latinoamerica_o_caribe')
),
ids AS (
    SELECT
        p.atributo_origen,
        p.atributo_nacimiento,
        ao.id AS origen_id,
        an.id AS nacimiento_id,
        ao.dominio_id
    FROM pares p
    JOIN atributos ao ON ao.nombre = p.atributo_origen
    JOIN atributos an
      ON an.nombre = p.atributo_nacimiento
     AND an.dominio_id = ao.dominio_id
)
SELECT
    i.atributo_origen,
    i.atributo_nacimiento,
    e.id AS entidad_id,
    e.nombre AS entidad,
    CASE
        WHEN eo.entidad_id IS NOT NULL
         AND en.entidad_id IS NULL THEN 'origen sin nacimiento en esa región'
        WHEN eo.entidad_id IS NULL
         AND en.entidad_id IS NOT NULL THEN 'nacimiento en región sin atributo de origen'
    END AS diferencia
FROM ids i
JOIN entidades e ON e.dominio_id = i.dominio_id
LEFT JOIN entidad_atributo eo
  ON eo.atributo_id = i.origen_id
 AND eo.entidad_id = e.id
LEFT JOIN entidad_atributo en
  ON en.atributo_id = i.nacimiento_id
 AND en.entidad_id = e.id
WHERE (eo.entidad_id IS NOT NULL) <> (en.entidad_id IS NOT NULL)
ORDER BY i.atributo_origen, diferencia, e.nombre;

-- 2. Fama en internet frente a creación de contenido.
-- Se conserva la distinción hasta revisar los casos exclusivos.
SELECT
    e.id AS entidad_id,
    e.nombre AS entidad,
    CASE
        WHEN fama.entidad_id IS NOT NULL
         AND creador.entidad_id IS NULL THEN 'fama en internet sin etiqueta de creador'
        ELSE 'creador sin etiqueta de fama en internet'
    END AS diferencia
FROM entidades e
JOIN atributos a_fama ON a_fama.nombre = 'es_famoso_internet'
JOIN atributos a_creador ON a_creador.nombre = 'es_creador_de_internet'
LEFT JOIN entidad_atributo fama
  ON fama.atributo_id = a_fama.id
 AND fama.entidad_id = e.id
LEFT JOIN entidad_atributo creador
  ON creador.atributo_id = a_creador.id
 AND creador.entidad_id = e.id
WHERE e.dominio_id = a_fama.dominio_id
  AND a_creador.dominio_id = a_fama.dominio_id
  AND (fama.entidad_id IS NOT NULL) <> (creador.entidad_id IS NOT NULL)
ORDER BY diferencia, e.nombre;

-- 3. Músicos frente a cantantes.
-- No se fusionan: existen instrumentistas/compositores no cantantes
-- y cantantes que no están etiquetados como músicos.
SELECT
    e.id AS entidad_id,
    e.nombre AS entidad,
    CASE
        WHEN musico.entidad_id IS NOT NULL
         AND cantante.entidad_id IS NULL THEN 'músico sin etiqueta de cantante'
        ELSE 'cantante sin etiqueta de músico'
    END AS diferencia
FROM entidades e
JOIN atributos a_musico ON a_musico.nombre = 'es_musico'
JOIN atributos a_cantante ON a_cantante.nombre = 'es_cantante'
LEFT JOIN entidad_atributo musico
  ON musico.atributo_id = a_musico.id
 AND musico.entidad_id = e.id
LEFT JOIN entidad_atributo cantante
  ON cantante.atributo_id = a_cantante.id
 AND cantante.entidad_id = e.id
WHERE e.dominio_id = a_musico.dominio_id
  AND a_cantante.dominio_id = a_musico.dominio_id
  AND (musico.entidad_id IS NOT NULL) <> (cantante.entidad_id IS NOT NULL)
ORDER BY diferencia, e.nombre;

-- 4. Atributos de ciudad de nacimiento con soporte muy bajo.
-- Se muestran como candidatos a revisión, no como eliminaciones
-- automáticas: una pregunta muy específica puede ser útil al final.
SELECT
    a.id,
    a.nombre,
    a.pregunta,
    COUNT(ea.entidad_id)::int AS entidades,
    ARRAY_AGG(e.nombre ORDER BY e.nombre)
        FILTER (WHERE e.id IS NOT NULL) AS personajes
FROM atributos a
LEFT JOIN entidad_atributo ea ON ea.atributo_id = a.id
LEFT JOIN entidades e ON e.id = ea.entidad_id
WHERE a.nombre IN (
    'nacio_en_knoxville',
    'nacio_en_houston',
    'nacio_en_nashua',
    'nacio_en_rio_piedras',
    'nacio_en_quilmes',
    'nacio_en_bayamon',
    'nacio_en_chipiona',
    'nacio_en_guanajuato',
    'nacio_en_hermosillo'
)
GROUP BY a.id, a.nombre, a.pregunta
ORDER BY entidades, a.nombre;
