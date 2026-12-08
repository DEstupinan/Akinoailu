-- ============================================================
-- 049_auditoria_cobertura_global_70.sql
-- Barrido final de perfiles restantes con baja cobertura en popularidad 70.
-- ============================================================

-- Fuentes:
-- Ace Ventura es humano y detective de mascotas, protagonista de su película.
-- https://www.sonypictures.com/movies/aceventurapetdetective
-- Agent 47 es el protagonista humano de Hitman y un asesino profesional.
-- https://ioi.dk/hitman/the-cast
-- Aloy es cazadora, heroína y protagonista de Horizon.
-- https://www.playstation.com/en-us/games/horizon-forbidden-west/
-- Apocalypse es un mutante antiguo con poderes, inmortalidad y liderazgo.
-- https://www.marvel.com/characters/apocalypse
-- Betty Boop evolucionó hasta convertirse en una estrella animada humana.
-- https://fleischerstudios.com/betty1
-- Don Gato lidera una pandilla de gatos antropomórficos parlantes.
-- https://www.hanna-barbera.com/
-- Papá Pitufo es adulto, líder y usa magia.
-- https://www.smurf.com/
-- Marcus Fenix es humano, adulto, protagonista y líder de escuadrón.
-- https://www.gearsofwar.com/en-us/games/gears-of-war/
-- Olive Oyl es humana y protagonista de sus propias historias.
-- https://kingfeatures.com/2021/08/just-call-me-olive-king-features-fresh-and-modern-take-on-olive-oyl-introduces-fans-to-a-more-dynamic-version-of-the-classic-heroine/
-- Pink Panther es el protagonista de una serie de cortos animados.
-- https://s25.q4cdn.com/634282354/files/doc_news/Owens-Corning-Marks-40-Years-With-MGMs-Pink-Panther-2020.pdf
-- Saber es un espíritu heroico invocado como Servant de la clase Saber.
-- https://www.fatestaynightusa.com/1st/story-chara/chara.html
-- Sam Fisher es el protagonista humano de Splinter Cell.
-- https://www.ubisoft.com/en-us/company/about-us/our-brands/tom-clancy-s-splinter-cell
-- Toni Kroos es adulto y exjugador profesional de fútbol.
-- https://www.realmadrid.com/es-ES/el-club/historia/leyendas-futbol/toni-kroos

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    -- Ace Ventura: humano; ya consta como adulto, detective y protagonista.
    (4, 864),

    -- Agent 47: humano, adulto y protagonista.
    (4, 865),
    (13, 865),
    (31, 865),

    -- Aloy: adulta, heroína y combatiente; ya consta como humana y protagonista.
    (13, 868),
    (34, 868),
    (38, 868),

    -- Apocalypse: poderes, liderazgo e inmortalidad.
    (36, 872),
    (39, 872),
    (103, 872),

    -- Betty Boop: adulta y protagonista.
    (13, 873),
    (31, 873),

    -- Don Gato: antropomórfico, parlante, líder y protagonista.
    (1527, 893),
    (3257, 893),
    (39, 893),
    (31, 893),

    -- Papá Pitufo: adulto, líder y usuario de magia.
    (13, 938),
    (39, 938),
    (37, 938),

    -- Marcus Fenix: humano, adulto, protagonista y líder.
    (4, 941),
    (13, 941),
    (31, 941),
    (39, 941),

    -- Olive Oyl: humana, adulta y protagonista.
    (4, 954),
    (13, 954),
    (31, 954),

    -- Pink Panther: protagonista de sus cortos.
    (31, 955),

    -- Saber: espíritu heroico y guerrera.
    (6, 967),
    (38, 967),

    -- Sam Fisher: humano, adulto y protagonista.
    (4, 970),
    (13, 970),
    (31, 970),

    -- Toni Kroos: adulto; ya consta como futbolista y deportista.
    (13, 984)
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (4, 864),
        (4, 865), (13, 865), (31, 865),
        (13, 868), (34, 868), (38, 868),
        (36, 872), (39, 872), (103, 872),
        (13, 873), (31, 873),
        (1527, 893), (3257, 893), (39, 893), (31, 893),
        (13, 938), (39, 938), (37, 938),
        (4, 941), (13, 941), (31, 941), (39, 941),
        (4, 954), (13, 954), (31, 954),
        (31, 955),
        (6, 967), (38, 967),
        (4, 970), (13, 970), (31, 970),
        (13, 984)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 049 fallida: % relaciones nuevas faltantes',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;
