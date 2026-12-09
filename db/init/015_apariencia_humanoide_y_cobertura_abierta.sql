-- ============================================================
-- 015_apariencia_humanoide_y_cobertura_abierta.sql
-- Amplía la clasificación por especie y apariencia y refuerza negativas.
--
-- es_humano describe la especie; tiene_apariencia_humanoide describe la
-- morfología visible. Son dimensiones distintas: un alienígena o animal
-- antropomórfico puede tener apariencia humanoide sin ser humano.
--
-- La tanda cubre más de 300 perfiles: personas reales, animales, alienígenas
-- y personajes humanoides no humanos. No se fija una cuota por personaje.
--
-- Corrige cinco clasificaciones animales erróneas detectadas en la auditoría:
-- Gintoki Sakata, Shaggy, Olivia Olivo, Popeye y Taiga Aisaka son humanos.
-- No se crean triggers ni reglas permanentes para nuevas entidades.
-- ============================================================

BEGIN;

DO $$
DECLARE v_dominio_id SMALLINT;
BEGIN
    SELECT id INTO v_dominio_id
    FROM dominios WHERE nombre = 'Personajes';
    IF v_dominio_id IS NULL THEN
        RAISE EXCEPTION 'No existe el dominio Personajes.';
    END IF;

    IF NOT EXISTS (SELECT 1 FROM atributos WHERE dominio_id=v_dominio_id AND nombre='es_humano')
       OR NOT EXISTS (SELECT 1 FROM atributos WHERE dominio_id=v_dominio_id AND nombre='es_animal')
       OR NOT EXISTS (SELECT 1 FROM atributos WHERE dominio_id=v_dominio_id AND nombre='es_persona_real')
       OR NOT EXISTS (SELECT 1 FROM atributos WHERE dominio_id=v_dominio_id AND nombre='es_alienigena') THEN
        RAISE EXCEPTION 'Faltan atributos base necesarios para esta ampliación.';
    END IF;
END
$$;

INSERT INTO atributos (dominio_id, nombre, pregunta)
SELECT id, 'tiene_apariencia_humanoide',
       '¿Tiene una forma corporal humana o humanoide en su apariencia más conocida, independientemente de su especie?'
FROM dominios
WHERE nombre = 'Personajes'
ON CONFLICT (dominio_id, nombre) DO NOTHING;

DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM atributos a
        JOIN dominios d ON d.id=a.dominio_id
        WHERE d.nombre='Personajes'
          AND a.nombre='tiene_apariencia_humanoide'
          AND a.pregunta='¿Tiene una forma corporal humana o humanoide en su apariencia más conocida, independientemente de su especie?'
    ) THEN
        RAISE EXCEPTION 'No se pudo crear o validar tiene_apariencia_humanoide.';
    END IF;
END
$$;

-- Corrige cinco personajes humanos etiquetados por error como animales.
UPDATE entidad_atributo
SET valor=FALSE
WHERE atributo_id=(SELECT id FROM atributos WHERE dominio_id=(SELECT id FROM dominios WHERE nombre='Personajes') AND nombre='es_animal')
  AND entidad_id IN (181,851,954,960,982)
  AND valor IS TRUE;

-- Popeye tampoco es un animal antropomórfico: es un personaje humano.
UPDATE entidad_atributo
SET valor=FALSE
WHERE atributo_id=(SELECT id FROM atributos WHERE dominio_id=(SELECT id FROM dominios WHERE nombre='Personajes') AND nombre='es_animal_antropomorfico')
  AND entidad_id=960
  AND valor IS TRUE;

-- No sobrescribir una clasificación humana negativa ya conocida.
DO $$
BEGIN
    IF EXISTS (
        SELECT 1
        FROM entidad_atributo existente
        JOIN atributos atributo ON atributo.id = existente.atributo_id
        WHERE atributo.dominio_id = (SELECT id FROM dominios WHERE nombre = 'Personajes')
          AND atributo.nombre = 'es_humano'
          AND existente.valor IS FALSE
          AND existente.entidad_id IN (
              SELECT ea.entidad_id
              FROM entidad_atributo ea
              JOIN atributos a ON a.id = ea.atributo_id
              WHERE a.dominio_id = (SELECT id FROM dominios WHERE nombre = 'Personajes')
                AND a.nombre = 'es_persona_real'
                AND ea.valor IS TRUE
              UNION
              SELECT id FROM entidades
              WHERE dominio_id = (SELECT id FROM dominios WHERE nombre = 'Personajes')
                AND id IN (181, 851, 954, 960, 982)
          )
    ) THEN
        RAISE EXCEPTION
            'Conflicto: una persona real o una de las cinco correcciones ya tiene es_humano=FALSE. No se sobrescribirá.';
    END IF;
END
$$;

-- Refuerza la pertenencia humana para personas reales y las cinco correcciones.
INSERT INTO entidad_atributo (atributo_id, entidad_id, valor)
SELECT humano.id, fuente.entidad_id, TRUE
FROM (
    SELECT ea.entidad_id
    FROM entidad_atributo ea
    JOIN atributos a ON a.id=ea.atributo_id
    WHERE a.dominio_id=(SELECT id FROM dominios WHERE nombre='Personajes')
      AND a.nombre='es_persona_real' AND ea.valor IS TRUE
    UNION
    SELECT id FROM entidades
    WHERE dominio_id=(SELECT id FROM dominios WHERE nombre='Personajes')
      AND id IN (181,851,954,960,982)
) fuente
CROSS JOIN atributos humano
WHERE humano.dominio_id=(SELECT id FROM dominios WHERE nombre='Personajes')
  AND humano.nombre='es_humano'
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

-- Las personas reales no son personajes animales.
DO $$
BEGIN
    IF EXISTS (
        SELECT 1
        FROM entidad_atributo real
        JOIN atributos ar ON ar.id=real.atributo_id
        JOIN entidad_atributo animal ON animal.entidad_id=real.entidad_id
        JOIN atributos aa ON aa.id=animal.atributo_id
        WHERE ar.nombre='es_persona_real' AND aa.nombre='es_animal'
          AND ar.dominio_id=(SELECT id FROM dominios WHERE nombre='Personajes')
          AND real.valor IS TRUE AND animal.valor IS TRUE
    ) THEN
        RAISE EXCEPTION 'Hay personas reales clasificadas también como animales; revisa el perfil.';
    END IF;
END
$$;

INSERT INTO entidad_atributo (atributo_id, entidad_id, valor)
SELECT animal.id, real.entidad_id, FALSE
FROM entidad_atributo real
JOIN atributos persona ON persona.id=real.atributo_id
CROSS JOIN atributos animal
WHERE persona.dominio_id=(SELECT id FROM dominios WHERE nombre='Personajes')
  AND persona.nombre='es_persona_real' AND real.valor IS TRUE
  AND animal.dominio_id=persona.dominio_id AND animal.nombre='es_animal'
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

-- Animales y especies alienígenas conocidas no humanas; se respetan híbridos
-- conocidos y cualquier relación humana TRUE preexistente.
CREATE TEMP TABLE lote_no_humano (
    entidad_id INT PRIMARY KEY
) ON COMMIT DROP;

INSERT INTO lote_no_humano (entidad_id)
SELECT DISTINCT ea.entidad_id
FROM entidad_atributo ea
JOIN atributos a ON a.id=ea.atributo_id
WHERE a.dominio_id=(SELECT id FROM dominios WHERE nombre='Personajes')
  AND a.nombre='es_animal' AND ea.valor IS TRUE
  AND ea.entidad_id NOT IN (181,851,954,960,982)
  AND NOT EXISTS (
      SELECT 1 FROM entidad_atributo h
      JOIN atributos ah ON ah.id=h.atributo_id
      WHERE ah.dominio_id=a.dominio_id AND ah.nombre='es_humano'
        AND h.entidad_id=ea.entidad_id AND h.valor IS TRUE
  )
ON CONFLICT (entidad_id) DO NOTHING;

INSERT INTO lote_no_humano (entidad_id)
SELECT ea.entidad_id
FROM entidad_atributo ea
JOIN atributos a ON a.id=ea.atributo_id
WHERE a.dominio_id=(SELECT id FROM dominios WHERE nombre='Personajes')
  AND a.nombre='es_alienigena' AND ea.valor IS TRUE
  AND ea.entidad_id NOT IN (69, 261, 1572)
  AND NOT EXISTS (
      SELECT 1 FROM entidad_atributo h
      JOIN atributos ah ON ah.id=h.atributo_id
      WHERE ah.dominio_id=a.dominio_id AND ah.nombre='es_humano'
        AND h.entidad_id=ea.entidad_id AND h.valor IS TRUE
  )
ON CONFLICT (entidad_id) DO NOTHING;

INSERT INTO entidad_atributo (atributo_id, entidad_id, valor)
SELECT humano.id, n.entidad_id, FALSE
FROM lote_no_humano n
CROSS JOIN atributos humano
WHERE humano.dominio_id=(SELECT id FROM dominios WHERE nombre='Personajes')
  AND humano.nombre='es_humano'
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

-- Propuestas morfológicas. TRUE para humanos y humanoides conocidos;
-- FALSE únicamente para siluetas claramente no humanoides.
CREATE TEMP TABLE lote_apariencia_humanoide (
    entidad_id INT NOT NULL,
    valor BOOLEAN NOT NULL
) ON COMMIT DROP;

INSERT INTO lote_apariencia_humanoide (entidad_id, valor)
SELECT ea.entidad_id, TRUE
FROM entidad_atributo ea
JOIN atributos a ON a.id=ea.atributo_id
WHERE a.dominio_id=(SELECT id FROM dominios WHERE nombre='Personajes')
  AND a.nombre='es_humano' AND ea.valor IS TRUE;

INSERT INTO lote_apariencia_humanoide (entidad_id, valor)
VALUES
    (2, TRUE),
    (18, TRUE),
    (20, TRUE),
    (42, TRUE),
    (49, TRUE),
    (55, TRUE),
    (57, TRUE),
    (68, TRUE),
    (69, TRUE),
    (77, TRUE),
    (79, TRUE),
    (81, TRUE),
    (94, TRUE),
    (104, TRUE),
    (118, TRUE),
    (133, TRUE),
    (145, TRUE),
    (146, TRUE),
    (151, TRUE),
    (164, TRUE),
    (167, TRUE),
    (190, TRUE),
    (256, TRUE),
    (261, TRUE),
    (283, TRUE),
    (304, TRUE),
    (310, TRUE),
    (312, TRUE),
    (324, TRUE),
    (348, TRUE),
    (360, TRUE),
    (362, TRUE),
    (373, TRUE),
    (412, TRUE),
    (423, TRUE),
    (443, TRUE),
    (473, TRUE),
    (480, TRUE),
    (492, TRUE),
    (506, TRUE),
    (514, TRUE),
    (564, TRUE),
    (567, TRUE),
    (610, TRUE),
    (630, TRUE),
    (635, TRUE),
    (649, TRUE),
    (691, TRUE),
    (728, TRUE),
    (757, TRUE),
    (773, TRUE),
    (782, TRUE),
    (811, TRUE),
    (832, TRUE),
    (850, TRUE),
    (870, TRUE),
    (883, TRUE),
    (911, TRUE),
    (924, TRUE),
    (967, TRUE),
    (999, TRUE),
    (1017, TRUE),
    (1028, TRUE),
    (1042, TRUE),
    (1044, TRUE),
    (1058, TRUE),
    (1087, TRUE),
    (1112, TRUE),
    (1135, TRUE),
    (1172, TRUE),
    (1196, TRUE),
    (1212, TRUE),
    (1213, TRUE),
    (1228, TRUE),
    (1243, TRUE),
    (1378, TRUE),
    (1381, TRUE),
    (1385, TRUE),
    (1423, TRUE),
    (1456, TRUE),
    (1488, TRUE),
    (1572, TRUE),
    (1582, TRUE),
    (1584, TRUE),
    (1652, TRUE),
    (1703, TRUE),
    (1836, TRUE),
    (1851, TRUE),
    (1867, TRUE),
    (1888, TRUE),
    (1909, TRUE),
    (1931, TRUE),
    (1966, TRUE),
    (2130, TRUE),
    (2191, TRUE),
    (2307, TRUE),
    (2311, TRUE),
    (2379, TRUE),
    (2392, TRUE),
    (2395, TRUE),
    (2437, TRUE),
    (2455, TRUE),
    (2460, TRUE),
    (2480, TRUE),
    (2856, TRUE),
    (3019, TRUE),
    (3182, TRUE),
    (3292, TRUE),
    (3462, TRUE),
    (3549, TRUE),
    (3645, TRUE),
    (3727, TRUE),
    (3754, TRUE),
    (3757, TRUE),
    (3815, TRUE),
    (3897, TRUE),
    (3903, TRUE),
    (4114, TRUE),
    (4117, TRUE),
    (4184, TRUE),
    (4273, TRUE),
    (4370, TRUE),
    (4387, TRUE),
    (4413, TRUE),
    (4419, TRUE),
    (4438, TRUE),
    (4466, TRUE),
    (4575, TRUE),
    (4613, TRUE),
    (4634, TRUE),
    (5080, TRUE),
    (5128, TRUE),
    (5193, TRUE),
    (5512, TRUE),
    (6852, TRUE),
    (6859, TRUE),
    (9, TRUE),
    (28, TRUE),
    (30, TRUE),
    (44, TRUE),
    (80, TRUE),
    (152, TRUE),
    (161, TRUE),
    (165, TRUE),
    (250, TRUE),
    (272, TRUE),
    (274, TRUE),
    (281, TRUE),
    (282, TRUE),
    (313, TRUE),
    (318, TRUE),
    (344, TRUE),
    (355, TRUE),
    (361, TRUE),
    (398, TRUE),
    (422, TRUE),
    (493, TRUE),
    (520, TRUE),
    (546, TRUE),
    (563, TRUE),
    (569, TRUE),
    (591, TRUE),
    (612, TRUE),
    (615, TRUE),
    (650, TRUE),
    (657, TRUE),
    (679, TRUE),
    (681, TRUE),
    (682, TRUE),
    (692, TRUE),
    (717, TRUE),
    (761, TRUE),
    (808, TRUE),
    (840, TRUE),
    (849, TRUE),
    (854, TRUE),
    (893, TRUE),
    (913, TRUE),
    (953, TRUE),
    (955, TRUE),
    (1013, TRUE),
    (1046, TRUE),
    (1055, TRUE),
    (1067, TRUE),
    (1077, TRUE),
    (1323, TRUE),
    (1667, TRUE),
    (1670, TRUE),
    (1712, TRUE),
    (1810, TRUE),
    (1835, TRUE),
    (2329, TRUE),
    (2342, TRUE),
    (2399, TRUE),
    (2515, TRUE),
    (2523, TRUE),
    (2784, TRUE);

INSERT INTO lote_apariencia_humanoide (entidad_id, valor)
VALUES
    (78, FALSE),
    (117, FALSE),
    (154, FALSE),
    (155, FALSE),
    (169, FALSE),
    (177, FALSE),
    (252, FALSE),
    (257, FALSE),
    (290, FALSE),
    (449, FALSE),
    (441, FALSE),
    (961, FALSE),
    (1125, FALSE),
    (1204, FALSE),
    (1441, FALSE),
    (1483, FALSE),
    (1532, FALSE),
    (1587, FALSE),
    (1858, FALSE),
    (1940, FALSE),
    (1955, FALSE),
    (2091, FALSE),
    (2444, FALSE),
    (2632, FALSE);

DO $$
BEGIN
    IF EXISTS (
        SELECT entidad_id FROM lote_apariencia_humanoide
        GROUP BY entidad_id HAVING COUNT(DISTINCT valor)>1
    ) THEN
        RAISE EXCEPTION 'Hay propuestas contradictorias de apariencia humanoide.';
    END IF;

    IF EXISTS (
        SELECT 1 FROM lote_apariencia_humanoide p
        LEFT JOIN entidades e ON e.id=p.entidad_id
        WHERE e.id IS NULL
    ) THEN
        RAISE EXCEPTION 'La tanda de apariencia contiene entidades inexistentes.';
    END IF;

    IF (SELECT COUNT(DISTINCT entidad_id) FROM lote_apariencia_humanoide)<300 THEN
        RAISE EXCEPTION 'La tanda debe cubrir al menos 300 personajes.';
    END IF;

    IF EXISTS (
        SELECT 1
        FROM lote_apariencia_humanoide p
        JOIN entidad_atributo ea
          ON ea.entidad_id=p.entidad_id
         AND ea.atributo_id=(
             SELECT id FROM atributos
             WHERE dominio_id=(SELECT id FROM dominios WHERE nombre='Personajes')
               AND nombre='tiene_apariencia_humanoide'
         )
        WHERE ea.valor IS DISTINCT FROM p.valor
    ) THEN
        RAISE EXCEPTION 'La apariencia humanoide propuesta contradice una relación previa.';
    END IF;
END
$$;

INSERT INTO entidad_atributo (atributo_id, entidad_id, valor)
SELECT (
           SELECT id FROM atributos
           WHERE dominio_id=(SELECT id FROM dominios WHERE nombre='Personajes')
             AND nombre='tiene_apariencia_humanoide'
       ),
       entidad_id,
       BOOL_OR(valor)
FROM lote_apariencia_humanoide
GROUP BY entidad_id
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

-- Verifica que la tanda cubre al menos 300 personas reales con animal=FALSE
-- y 300 perfiles con apariencia humanoide conocida.
DO $$
DECLARE v_personas INT; v_apariencias INT;
BEGIN
    SELECT COUNT(DISTINCT ea.entidad_id) INTO v_personas
    FROM entidad_atributo ea
    JOIN atributos persona ON persona.id=ea.atributo_id
    JOIN entidad_atributo animal ON animal.entidad_id=ea.entidad_id
    JOIN atributos aa ON aa.id=animal.atributo_id
    WHERE persona.nombre='es_persona_real'
      AND persona.dominio_id=(SELECT id FROM dominios WHERE nombre='Personajes')
      AND ea.valor IS TRUE
      AND aa.nombre='es_animal'
      AND animal.valor IS FALSE;

    SELECT COUNT(DISTINCT ea.entidad_id) INTO v_apariencias
    FROM entidad_atributo ea
    JOIN atributos a ON a.id=ea.atributo_id
    WHERE a.dominio_id=(SELECT id FROM dominios WHERE nombre='Personajes')
      AND a.nombre='tiene_apariencia_humanoide';

    IF v_personas<300 THEN
        RAISE EXCEPTION 'Solo se cubrieron % personas reales con es_animal=FALSE.',v_personas;
    END IF;
    IF v_apariencias<300 THEN
        RAISE EXCEPTION 'La cobertura humanoide quedó por debajo de 300 personajes.';
    END IF;

    RAISE NOTICE 'Cobertura aplicada: % personas reales no animales; % perfiles con apariencia humanoide conocida.',
        v_personas,v_apariencias;
END
$$;

COMMIT;
