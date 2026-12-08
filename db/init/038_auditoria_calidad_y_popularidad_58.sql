-- ============================================================
-- 038_auditoria_calidad_y_popularidad_58.sql
-- Auditoría de cobertura para perfiles seleccionados de popularidad 58.
-- ============================================================

-- Fuentes:
-- Atom Eve es una superheroína humana adolescente con poderes.
-- https://imagecomics.com/comics/series/invincible
-- Hellboy es un demonio adulto e investigador paranormal que combate con armas.
-- https://images.darkhorse.com/darkhorse/index_images/blog/hellboy_timeline.pdf
-- Julia Child fue cocinera, autora y presentadora de televisión.
-- https://www.pbs.org/food/chefs/julia-child
-- Pyra es una Blade ígnea, Aegis y personaje central de Xenoblade Chronicles 2.
-- https://www.nintendo.com/en-gb/News/2017/November/Meet-some-of-the-cast-of-Xenoblade-Chronicles-2-1303597.html
-- Zelensky fue actor, guionista, productor, comediante y presidente de Ucrania.
-- https://www.president.gov.ua/en/president/biografiya
-- Checo Pérez es adulto y nació en Guadalajara, México.
-- https://www.formula1.com/en/drivers/sergio-perez
-- Doctor Manhattan fue humano y adquiere existencia y poderes extraordinarios.
-- https://www.dc.com/characters/watchmen
-- Mark Grayson/Invincible es un adolescente protagonista con poderes y fuerza sobrehumana.
-- https://imagecomics.com/comics/series/invincible

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    -- Atom Eve: humana, menor y protagonista.
    (4, 2360),
    (14, 2360),
    (31, 2360),

    -- Hellboy: adulto, combatiente y usuario de armas de fuego.
    (13, 2395),
    (38, 2395),
    (3452, 2395),

    -- Julia Child: adulta, escritora y presentadora.
    (13, 2411),
    (63, 2411),
    (67, 2411),

    -- Pyra: personaje central de Xenoblade Chronicles 2.
    (31, 2461),

    -- Zelensky: adulto, líder, actor, comediante, guionista y productor.
    (13, 2485),
    (39, 2485),
    (61, 2485),
    (66, 2485),
    (3536, 2485),
    (2220, 2485),

    -- Checo Pérez: adulto y nacido en México.
    (13, 2370),
    (1875, 2370),

    -- Doctor Manhattan: antiguo humano, adulto, sobrenatural e inmortal.
    (4, 2379),
    (13, 2379),
    (6, 2379),
    (103, 2379),

    -- Invincible: adolescente, protagonista y combatiente.
    (14, 2400),
    (31, 2400),
    (38, 2400)
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (4, 2360), (14, 2360), (31, 2360),
        (13, 2395), (38, 2395), (3452, 2395),
        (13, 2411), (63, 2411), (67, 2411),
        (31, 2461),
        (13, 2485), (39, 2485), (61, 2485), (66, 2485), (3536, 2485), (2220, 2485),
        (13, 2370), (1875, 2370),
        (4, 2379), (13, 2379), (6, 2379), (103, 2379),
        (14, 2400), (31, 2400), (38, 2400)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 038 fallida: % relaciones nuevas faltantes',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;
