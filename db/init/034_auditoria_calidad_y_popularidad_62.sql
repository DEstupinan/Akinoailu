-- ============================================================
-- 034_auditoria_calidad_y_popularidad_62.sql
-- Auditoría de cobertura para perfiles seleccionados de popularidad 62.
-- ============================================================

-- Fuentes:
-- BoJack es un caballo protagonista y antiguo actor de televisión.
-- https://www.netflix.com/title/70300800
-- Charlie Harper es un adulto, escritor de jingles y músico.
-- https://www.youtube.com/watch?v=kzikurR6Kxk
-- Diablo es el Señor del Terror y uno de los Prime Evils.
-- https://news.blizzard.com/en-us/article/24055600/face-the-lord-of-terror-in-diablo-now-available-on-battle-net
-- Johnny English es el protagonista de las misiones como agente secreto británico.
-- https://www.universalpicturesathome.com/movies/johnny-english
-- Killer Croc es un metahumano reptiliano con fuerza y resistencia aumentadas.
-- https://www.dc.com/characters/killer-croc
-- Sylvanas fue transformada en banshee, lideró a los Renegados y fue Ranger-General.
-- https://worldofwarcraft.blizzard.com/en-us/news/3608311/leaders-of-the-alliance-and-horde-sylvanas-windrunner
-- Thrall fue chamán, guerrero y jefe de guerra de la Horda.
-- https://worldofwarcraft.blizzard.com/en-us/news/1831391

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    -- BoJack: caballo antropomórfico, adulto, actor y protagonista.
    (1527, 1835),
    (13, 1835),
    (61, 1835),
    (31, 1835),

    -- Charlie Harper: humano adulto, músico, compositor y protagonista.
    (4, 1840),
    (13, 1840),
    (57, 1840),
    (59, 1840),
    (31, 1840),

    -- Diablo: antagonista, líder, con poderes y uso de magia.
    (32, 1855),
    (39, 1855),
    (36, 1855),
    (37, 1855),

    -- Johnny English: protagonista de sus películas.
    (31, 1899),

    -- Killer Croc: monstruo/metahumano con fuerza extraordinaria y capacidad de combate.
    (8, 1909),
    (36, 1909),
    (38, 1909),

    -- Sylvanas: ser sobrenatural, líder, guerrera, no-muerta y arquera.
    (6, 1966),
    (39, 1966),
    (38, 1966),
    (3254, 1966),
    (3450, 1966),

    -- Thrall: líder, guerrero, chamán y usuario de poderes elementales.
    (39, 1968),
    (38, 1968),
    (37, 1968),
    (36, 1968)
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (1527, 1835), (13, 1835), (61, 1835), (31, 1835),
        (4, 1840), (13, 1840), (57, 1840), (59, 1840), (31, 1840),
        (32, 1855), (39, 1855), (36, 1855), (37, 1855),
        (31, 1899),
        (8, 1909), (36, 1909), (38, 1909),
        (6, 1966), (39, 1966), (38, 1966), (3254, 1966), (3450, 1966),
        (39, 1968), (38, 1968), (37, 1968), (36, 1968)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 034 fallida: % relaciones nuevas faltantes',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;
