-- ============================================================
-- 016_negativas_personas_reales.sql
-- Completa dos exclusiones seguras para personas reales:
-- - es_robot = FALSE
-- - es_alienigena = FALSE
--
-- Se aplica a todas las entidades marcadas explícitamente como
-- es_persona_real = TRUE. No infiere que una persona real no pueda
-- ser una deidad o un ser sobrenatural: hay figuras históricas y
-- religiosas cuya clasificación puede solaparse con esos conceptos.
--
-- Tanda dinámica: cubre todos los perfiles reales existentes, con
-- un mínimo exigido de 300. No crea triggers ni cuotas por perfil.
-- ============================================================

BEGIN;
LOCK TABLE entidad_atributo IN SHARE ROW EXCLUSIVE MODE;

DO $$
DECLARE
    v_dominio_id SMALLINT;
    v_persona_id INT;
    v_robot_id INT;
    v_alien_id INT;
    v_personas INT;
BEGIN
    SELECT id INTO v_dominio_id
    FROM dominios
    WHERE lower(nombre) = 'personajes';

    IF v_dominio_id IS NULL THEN
        RAISE EXCEPTION 'No existe el dominio Personajes.';
    END IF;

    SELECT id INTO v_persona_id
    FROM atributos
    WHERE dominio_id = v_dominio_id
      AND nombre = 'es_persona_real';

    SELECT id INTO v_robot_id
    FROM atributos
    WHERE dominio_id = v_dominio_id
      AND nombre = 'es_robot';

    SELECT id INTO v_alien_id
    FROM atributos
    WHERE dominio_id = v_dominio_id
      AND nombre = 'es_alienigena';

    IF v_persona_id IS NULL OR v_robot_id IS NULL OR v_alien_id IS NULL THEN
        RAISE EXCEPTION 'Faltan atributos para completar las negativas de personas reales.';
    END IF;

    SELECT COUNT(DISTINCT ea.entidad_id)::INT
    INTO v_personas
    FROM entidad_atributo ea
    WHERE ea.atributo_id = v_persona_id
      AND ea.valor IS TRUE;

    IF v_personas < 300 THEN
        RAISE EXCEPTION
            'La tanda requiere al menos 300 personas reales; se encontraron %.',
            v_personas;
    END IF;

    IF EXISTS (
        SELECT 1
        FROM entidad_atributo real
        JOIN entidad_atributo oposicion
          ON oposicion.entidad_id = real.entidad_id
         AND oposicion.atributo_id IN (v_robot_id, v_alien_id)
        WHERE real.atributo_id = v_persona_id
          AND real.valor IS TRUE
          AND oposicion.valor IS TRUE
    ) THEN
        RAISE EXCEPTION
            'Hay una persona real marcada también como robot o extraterrestre. Revisa el conflicto antes de continuar.';
    END IF;
END
$$;

CREATE TEMP TABLE lote_negativas_personas_reales (
    atributo_id INT NOT NULL,
    entidad_id INT NOT NULL,
    PRIMARY KEY (atributo_id, entidad_id)
) ON COMMIT DROP;

INSERT INTO lote_negativas_personas_reales (atributo_id, entidad_id)
SELECT destino.id, real.entidad_id
FROM entidad_atributo real
JOIN atributos persona
  ON persona.id = real.atributo_id
 AND persona.nombre = 'es_persona_real'
JOIN dominios d
  ON d.id = persona.dominio_id
 AND lower(d.nombre) = 'personajes'
CROSS JOIN LATERAL (
    VALUES ('es_robot'), ('es_alienigena')
) AS claves(nombre)
JOIN atributos destino
  ON destino.dominio_id = persona.dominio_id
 AND destino.nombre = claves.nombre
WHERE real.valor IS TRUE;

DO $$
DECLARE
    v_personas INT;
    v_relaciones INT;
BEGIN
    SELECT COUNT(DISTINCT entidad_id)::INT
    INTO v_personas
    FROM lote_negativas_personas_reales;

    SELECT COUNT(*)::INT
    INTO v_relaciones
    FROM lote_negativas_personas_reales;

    IF v_personas < 300 OR v_relaciones <> v_personas * 2 THEN
        RAISE EXCEPTION
            'Lote incompleto: % perfiles y % relaciones negativas.',
            v_personas, v_relaciones;
    END IF;
END
$$;

INSERT INTO entidad_atributo (atributo_id, entidad_id, valor)
SELECT atributo_id, entidad_id, FALSE
FROM lote_negativas_personas_reales
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    v_personas INT;
    v_verificados INT;
BEGIN
    SELECT COUNT(DISTINCT ea.entidad_id)::INT
    INTO v_personas
    FROM entidad_atributo ea
    JOIN atributos a ON a.id = ea.atributo_id
    JOIN dominios d ON d.id = a.dominio_id
    WHERE lower(d.nombre) = 'personajes'
      AND a.nombre = 'es_persona_real'
      AND ea.valor IS TRUE;

    SELECT COUNT(DISTINCT real.entidad_id)::INT
    INTO v_verificados
    FROM entidad_atributo real
    JOIN atributos persona ON persona.id = real.atributo_id
    JOIN dominios d ON d.id = persona.dominio_id
    WHERE lower(d.nombre) = 'personajes'
      AND persona.nombre = 'es_persona_real'
      AND real.valor IS TRUE
      AND EXISTS (
          SELECT 1
          FROM entidad_atributo robot
          JOIN atributos ar ON ar.id = robot.atributo_id
          WHERE robot.entidad_id = real.entidad_id
            AND ar.dominio_id = persona.dominio_id
            AND ar.nombre = 'es_robot'
            AND robot.valor IS FALSE
      )
      AND EXISTS (
          SELECT 1
          FROM entidad_atributo alien
          JOIN atributos aa ON aa.id = alien.atributo_id
          WHERE alien.entidad_id = real.entidad_id
            AND aa.dominio_id = persona.dominio_id
            AND aa.nombre = 'es_alienigena'
            AND alien.valor IS FALSE
      );

    IF v_verificados <> v_personas THEN
        RAISE EXCEPTION
            'Verificación fallida: % de % personas reales tienen ambas negativas.',
            v_verificados, v_personas;
    END IF;

    RAISE NOTICE
        'Tanda completada: % perfiles reales con es_robot=FALSE y es_alienigena=FALSE.',
        v_verificados;
END
$$;

COMMIT;
