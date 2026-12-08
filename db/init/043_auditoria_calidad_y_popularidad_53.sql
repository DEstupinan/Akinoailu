-- ============================================================
-- 043_auditoria_calidad_y_popularidad_53.sql
-- Auditoría de cobertura para perfiles seleccionados de popularidad 53.
-- ============================================================

-- Fuentes:
-- Bloody Mary es una aparición fantasmal de una leyenda urbana.
-- https://folklore.usc.edu/bloody-mary-american-urban-legend/
-- La Siguanaba es una mujer sobrenatural que atrae y daña a sus víctimas.
-- https://folklore.usc.edu/la-siguanaba-2/
-- El Silbón es un espectro vengativo del folclore venezolano.
-- https://digitalcommons.unf.edu/pandion_unf/vol5/iss1/6/
-- André the Giant fue luchador y actor, además de adulto.
-- https://www.wwe.com/superstars/andrethegiant
-- Diego Forlán fue futbolista profesional uruguayo.
-- https://www.un.org/youthaffairs/en/diego-forlan-0
-- Jackie Robinson fue adulto y líder del movimiento por los derechos civiles.
-- https://www.archives.gov/education/lessons/jackie-robinson
-- Andy Murray es tenista profesional adulto.
-- https://www.atptour.com/en/players/andy-murray/mc10/overview
-- Wilt Chamberlain fue adulto, jugador de baloncesto y actor.
-- https://www.nba.com/sixers/76ers-alumni/wilt-chamberlain

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    -- Bloody Mary: figura antagonista de la leyenda urbana.
    (32, 3054),

    -- La Siguanaba: antagonista y villana folclórica.
    (32, 3114),
    (33, 3114),

    -- El Silbón: antagonista y villano espectral.
    (32, 3077),
    (33, 3077),

    -- André the Giant: adulto y actor, además de luchador profesional.
    (13, 3043),
    (61, 3043),

    -- Diego Forlán: adulto; ya consta como futbolista y deportista.
    (13, 3072),

    -- Jackie Robinson: adulto y líder del movimiento por los derechos civiles.
    (13, 3098),
    (39, 3098),

    -- Andy Murray: adulto; ya consta como tenista.
    (13, 3042),

    -- Wilt Chamberlain: adulto y actor, además de baloncestista.
    (13, 3161),
    (61, 3161)
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (32, 3054),
        (32, 3114), (33, 3114),
        (32, 3077), (33, 3077),
        (13, 3043), (61, 3043),
        (13, 3072),
        (13, 3098), (39, 3098),
        (13, 3042),
        (13, 3161), (61, 3161)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 043 fallida: % relaciones nuevas faltantes',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;
