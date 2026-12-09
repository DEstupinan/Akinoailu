-- ============================================================
-- 011_clasificaciones_generales.sql
-- Completa valores negativos derivados de clasificaciones incompatibles.
-- Este archivo se ejecuta solamente durante la carga inicial o una migración.
--
-- Pares tratados:
-- - es_persona_real / es_personaje_ficticio
-- - es_masculino / es_femenino
-- - es_humano / es_animal
--
-- Regla:
-- Si un lado está explícitamente en TRUE y el otro no tiene relación,
-- se registra el segundo lado en FALSE.
--
-- No se infieren datos cuando ambos lados son desconocidos.
-- Tampoco se modifican relaciones existentes.
-- ============================================================

BEGIN;

DO $$
DECLARE
    v_dominio_id SMALLINT;
    v_izquierdo_id INT;
    v_derecho_id INT;
    v_par RECORD;
    v_insertadas INT;
BEGIN
    SELECT id
    INTO v_dominio_id
    FROM dominios
    WHERE nombre = 'Personajes';

    IF v_dominio_id IS NULL THEN
        RAISE EXCEPTION 'No existe el dominio Personajes.';
    END IF;

    FOR v_par IN
        SELECT *
        FROM (VALUES
            ('es_persona_real', 'es_personaje_ficticio'),
            ('es_masculino', 'es_femenino'),
            ('es_humano', 'es_animal')
        ) AS parejas(atributo_izquierdo, atributo_derecho)
    LOOP
        SELECT id
        INTO v_izquierdo_id
        FROM atributos
        WHERE dominio_id = v_dominio_id
          AND nombre = v_par.atributo_izquierdo;

        SELECT id
        INTO v_derecho_id
        FROM atributos
        WHERE dominio_id = v_dominio_id
          AND nombre = v_par.atributo_derecho;

        IF v_izquierdo_id IS NULL OR v_derecho_id IS NULL THEN
            RAISE EXCEPTION
                'Falta uno de los atributos de la pareja % / %.',
                v_par.atributo_izquierdo,
                v_par.atributo_derecho;
        END IF;

        -- Una entidad no puede afirmar simultáneamente ambos lados del par.
        IF EXISTS (
            SELECT 1
            FROM entidad_atributo izquierdo
            JOIN entidad_atributo derecho
              ON derecho.entidad_id = izquierdo.entidad_id
            JOIN entidades e
              ON e.id = izquierdo.entidad_id
             AND e.dominio_id = v_dominio_id
            WHERE izquierdo.atributo_id = v_izquierdo_id
              AND izquierdo.valor IS TRUE
              AND derecho.atributo_id = v_derecho_id
              AND derecho.valor IS TRUE
        ) THEN
            RAISE EXCEPTION
                'Conflicto en la pareja % / %: hay entidades con ambos valores TRUE.',
                v_par.atributo_izquierdo,
                v_par.atributo_derecho;
        END IF;

        -- Completa únicamente el valor opuesto que falta.
        -- Los registros existentes (incluidos los FALSE) se conservan.
        INSERT INTO entidad_atributo (atributo_id, entidad_id, valor)
        SELECT
            CASE
                WHEN conocido.atributo_id = v_izquierdo_id
                    THEN v_derecho_id
                ELSE v_izquierdo_id
            END,
            conocido.entidad_id,
            FALSE
        FROM entidad_atributo conocido
        JOIN entidades e
          ON e.id = conocido.entidad_id
         AND e.dominio_id = v_dominio_id
        WHERE conocido.atributo_id IN (v_izquierdo_id, v_derecho_id)
          AND conocido.valor IS TRUE
          AND NOT EXISTS (
              SELECT 1
              FROM entidad_atributo opuesto
              WHERE opuesto.entidad_id = conocido.entidad_id
                AND opuesto.atributo_id = CASE
                    WHEN conocido.atributo_id = v_izquierdo_id
                        THEN v_derecho_id
                    ELSE v_izquierdo_id
                END
          )
        ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

        GET DIAGNOSTICS v_insertadas = ROW_COUNT;

        RAISE NOTICE
            'Pareja % / %: se añadieron % negativas.',
            v_par.atributo_izquierdo,
            v_par.atributo_derecho,
            v_insertadas;

        -- Verifica que cada TRUE tenga el valor incompatible explícitamente FALSE.
        IF EXISTS (
            SELECT 1
            FROM entidad_atributo conocido
            JOIN entidades e
              ON e.id = conocido.entidad_id
             AND e.dominio_id = v_dominio_id
            WHERE conocido.atributo_id IN (v_izquierdo_id, v_derecho_id)
              AND conocido.valor IS TRUE
              AND NOT EXISTS (
                  SELECT 1
                  FROM entidad_atributo opuesto
                  WHERE opuesto.entidad_id = conocido.entidad_id
                    AND opuesto.atributo_id = CASE
                        WHEN conocido.atributo_id = v_izquierdo_id
                            THEN v_derecho_id
                        ELSE v_izquierdo_id
                    END
                    AND opuesto.valor IS FALSE
              )
        ) THEN
            RAISE EXCEPTION
                'No se pudo completar la pareja % / %.',
                v_par.atributo_izquierdo,
                v_par.atributo_derecho;
        END IF;
    END LOOP;
END
$$;

COMMIT;
