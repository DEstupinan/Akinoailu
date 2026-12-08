-- ============================================================
-- 044_auditoria_calidad_y_popularidad_52.sql
-- Auditoría de cobertura para perfiles seleccionados de popularidad 52.
-- ============================================================

-- Fuentes:
-- Jesús y Moisés son figuras adultas y centrales de las tradiciones bíblicas.
-- https://www.britannica.com/biography/Jesus
-- https://www.britannica.com/biography/Moses-Hebrew-prophet
-- Selena Quintanilla fue cantante, compositora y bailarina.
-- https://www.tshaonline.org/handbook/entries/quintanilla-perez-selena-selena
-- Bret Hart tuvo una carrera de lucha profesional y experiencia como actor.
-- https://brethart.com/bio/
-- Miroslav Klose es adulto y actualmente entrenador de fútbol.
-- https://datencenter.dfb.de/en/data-center/people/miroslav-klose/coach
-- Shinji Kagawa es adulto y futbolista profesional.
-- https://www.cerezo.jp/en/team/players/shinji_kagawa/
-- Atreus es un personaje jugable, humano y capaz de transformarse en lobo.
-- https://www.playstation.com/es-es/editorial/god-of-war-ragnarok-evolution-of-atreus/

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    -- Jesús: adulto y líder espiritual.
    (13, 3235),
    (39, 3235),

    -- Moisés: adulto; ya consta como líder.
    (13, 3266),

    -- Selena: compositora y bailarina, además de cantante y música.
    (59, 3295),
    (60, 3295),

    -- Bret Hart: adulto y actor, además de luchador profesional.
    (13, 3188),
    (61, 3188),

    -- Miroslav Klose: adulto y entrenador/director técnico.
    (13, 3265),
    (56, 3265),

    -- Shinji Kagawa: adulto; ya consta como futbolista profesional.
    (13, 3297),

    -- Atreus: protagonista, con poderes y capacidad de transformarse en lobo.
    (31, 3182),
    (36, 3182),
    (3404, 3182)
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (13, 3235), (39, 3235),
        (13, 3266),
        (59, 3295), (60, 3295),
        (13, 3188), (61, 3188),
        (13, 3265), (56, 3265),
        (13, 3297),
        (31, 3182), (36, 3182), (3404, 3182)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 044 fallida: % relaciones nuevas faltantes',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;
