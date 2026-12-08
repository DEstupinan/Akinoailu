-- ============================================================
-- 033_auditoria_calidad_y_popularidad_63.sql
-- Auditoría de cobertura para perfiles seleccionados de popularidad 63.
-- ============================================================

-- Fuentes:
-- Austin Powers es un agente secreto británico y protagonista adulto.
-- https://iconfilmdistribution.co.uk/our-films/austin-powers
-- Garen es guerrero de la Vanguardia, de la familia Crownguard y porta una espada.
-- https://www.leagueoflegends.com/es-es/champions/garen/
-- Hawk Moth es Gabriel Agreste y obtiene poderes del Miraculous de la Mariposa.
-- https://www.miraculousladybug.com/characters/hawk-moth/
-- Poison Ivy controla la vida vegetal mediante sus poderes.
-- https://www.dc.com/characters/poison-ivy
-- Ladybug es una estudiante de secundaria, superheroína y usa un yo-yo.
-- https://miraculous.com/characters/ladybug/
-- Swiper es un zorro que roba objetos y habla.
-- https://www.paramountplus.com/sneak-peak/meet-the-characters-from-dora-the-explorer/
-- Sage posee habilidades Radiant de curación y resurrección, y lidera el entrenamiento.
-- https://playvalorant.com/en-us/agents/sage/

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    -- Austin Powers: humano y adulto; ya constan protagonismo y espionaje.
    (4, 1708),
    (13, 1708),

    -- Garen: humano, adulto, líder y usuario de espada.
    (4, 1737),
    (13, 1737),
    (39, 1737),
    (3454, 1737),

    -- Hawk Moth: humano, adulto y usuario de poderes del Miraculous.
    (4, 1743),
    (13, 1743),
    (36, 1743),

    -- Poison Ivy: controla plantas mediante sus poderes.
    (36, 1745),

    -- Ladybug: humana, menor, protagonista, superheroína, poderosa y usa su yo-yo.
    (4, 1765),
    (14, 1765),
    (31, 1765),
    (34, 1765),
    (36, 1765),
    (3451, 1765),

    -- Swiper: zorro antropomórfico y ladrón.
    (1527, 1810),
    (3247, 1810),

    -- Sage: sus habilidades Radiant son poderes extraordinarios y ejerce liderazgo.
    (36, 1799),
    (39, 1799)
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (4, 1708), (13, 1708),
        (4, 1737), (13, 1737), (39, 1737), (3454, 1737),
        (4, 1743), (13, 1743), (36, 1743),
        (36, 1745),
        (4, 1765), (14, 1765), (31, 1765), (34, 1765), (36, 1765), (3451, 1765),
        (1527, 1810), (3247, 1810),
        (36, 1799), (39, 1799)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 033 fallida: % relaciones nuevas faltantes',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;
