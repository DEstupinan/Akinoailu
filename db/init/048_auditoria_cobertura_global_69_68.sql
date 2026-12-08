-- ============================================================
-- 048_auditoria_cobertura_global_69_68.sql
-- Barrido complementario de perfiles con menor cobertura en popularidad 69–68.
-- ============================================================

-- Fuentes:
-- Gwen Stacy es humana y adolescente; su versión Spider-Gwen es superheroína con poderes.
-- https://www.marvel.com/characters/spider-gwen-gwen-stacy
-- She-Ra/Adora es heroína, guerrera y líder con poderes mágicos.
-- https://www.dreamworks.com/shows/she-ra-and-the-princesses-of-power
-- Splinter es una rata antropomórfica, maestro de artes marciales y figura paterna de las Tortugas Ninja.
-- https://www.nick.com/shows/teenage-mutant-ninja-turtles
-- Abby Anderson es humana, adulta, combatiente y protagonista de The Last of Us Part II.
-- https://www.playstation.com/en-us/the-last-of-us/
-- Dante es un híbrido humano-demonio que usa espada, pistolas y poderes sobrenaturales.
-- https://static.capcom.com/manuals/dmcdevilmaycry/DMCDEVILMAYCRY_PS3_DMNL_ES.pdf
-- El Grinch es un adulto y protagonista de su historia.
-- https://www.illumination.com/movie/dr-seuss-the-grinch/
-- Kero es una bestia guardiana antropomórfica y parlante.
-- https://ccsakura-official.com/
-- Kraven es humano, adulto y cazador/combatiente.
-- https://www.marvel.com/characters/kraven-sergei-kravinoff
-- Lady Dimitrescu es una humana mutada, adulta y antagonista con poderes.
-- https://www.residentevil.com/village/us/
-- Michonne es humana, adulta, combatiente y usuaria de katana.
-- https://www.si.edu/object/nmah_1862584
-- Mr. X es un Tyrant bioorgánico de Umbrella.
-- https://blog.playstation.com/?p=207056
-- Mumm-Ra es un hechicero sobrenatural, monstruoso, transformable y villano.
-- https://thundercats.org/encyclopedia/characters/mumm-ra/
-- Shredder es líder del Foot Clan y principal villano de las Tortugas Ninja.
-- https://ninjaturtles.tv/encyclopedia/characters/shredder-2003/
-- Tai Kamiya es humano, menor, protagonista y líder de los niños elegidos.
-- https://digimon.net/reference_en/detail.php?directory_name=agumon
-- Thibaut Courtois es adulto y portero profesional.
-- https://www.realmadrid.com/en-US/football/first-team/players/thibaut-courtois
-- Virgil van Dijk es adulto y capitán del Liverpool.
-- https://www.liverpoolfc.com/team/mens/player/virgil-van-dijk

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    -- Gwen Stacy: humana, menor, superheroína y con poderes.
    (4, 1026),
    (14, 1026),
    (34, 1026),
    (36, 1026),

    -- She-Ra: humana, protagonista, heroína, poderosa, guerrera y líder.
    (4, 1074),
    (31, 1074),
    (34, 1074),
    (36, 1074),
    (38, 1074),
    (39, 1074),

    -- Splinter: animal antropomórfico, parlante, guerrero, líder y padre adoptivo.
    (1527, 1077),
    (3257, 1077),
    (38, 1077),
    (39, 1077),
    (3259, 1077),

    -- Abby Anderson: humana, adulta, protagonista, combatiente y usuaria de armas de fuego.
    (4, 995),
    (13, 995),
    (31, 995),
    (38, 995),
    (3452, 995),

    -- Dante: humano híbrido adulto, con poderes, guerrero, espadachín y pistolero.
    (4, 1009),
    (13, 1009),
    (36, 1009),
    (38, 1009),
    (3454, 1009),
    (3452, 1009),

    -- El Grinch: adulto y protagonista.
    (13, 1017),
    (31, 1017),

    -- Kero: bestia antropomórfica y parlante.
    (1527, 1040),
    (3257, 1040),

    -- Kraven: humano, adulto, combatiente y usuario de armas.
    (4, 1043),
    (13, 1043),
    (38, 1043),
    (3451, 1043),

    -- Lady Dimitrescu: humana mutada, adulta, antagonista y poderosa.
    (4, 1044),
    (13, 1044),
    (32, 1044),
    (36, 1044),

    -- Michonne: humana adulta, protagonista, guerrera y usuaria de katana.
    (4, 1056),
    (13, 1056),
    (31, 1056),
    (38, 1056),
    (3454, 1056),

    -- Mr. X: monstruo bioorgánico, antagonista, villano y poderoso.
    (8, 1057),
    (32, 1057),
    (33, 1057),
    (36, 1057),

    -- Mumm-Ra: ser sobrenatural, monstruo, antagonista, villano, poderoso, mago, líder y cambiaformas.
    (6, 1058),
    (8, 1058),
    (32, 1058),
    (33, 1058),
    (36, 1058),
    (37, 1058),
    (39, 1058),
    (3404, 1058),

    -- Shredder: humano adulto, líder, guerrero y usuario de armas.
    (4, 1075),
    (13, 1075),
    (39, 1075),
    (38, 1075),
    (3451, 1075),

    -- Tai Kamiya: humano, menor, protagonista y líder.
    (4, 1078),
    (14, 1078),
    (31, 1078),
    (39, 1078),

    -- Thibaut Courtois: adulto; ya consta como futbolista y portero.
    (13, 1079),

    -- Virgil van Dijk: adulto y líder/capitán.
    (13, 1082),
    (39, 1082)
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (4, 1026), (14, 1026), (34, 1026), (36, 1026),
        (4, 1074), (31, 1074), (34, 1074), (36, 1074), (38, 1074), (39, 1074),
        (1527, 1077), (3257, 1077), (38, 1077), (39, 1077), (3259, 1077),
        (4, 995), (13, 995), (31, 995), (38, 995), (3452, 995),
        (4, 1009), (13, 1009), (36, 1009), (38, 1009), (3454, 1009), (3452, 1009),
        (13, 1017), (31, 1017),
        (1527, 1040), (3257, 1040),
        (4, 1043), (13, 1043), (38, 1043), (3451, 1043),
        (4, 1044), (13, 1044), (32, 1044), (36, 1044),
        (4, 1056), (13, 1056), (31, 1056), (38, 1056), (3454, 1056),
        (8, 1057), (32, 1057), (33, 1057), (36, 1057),
        (6, 1058), (8, 1058), (32, 1058), (33, 1058),
        (36, 1058), (37, 1058), (39, 1058), (3404, 1058),
        (4, 1075), (13, 1075), (39, 1075), (38, 1075), (3451, 1075),
        (4, 1078), (14, 1078), (31, 1078), (39, 1078),
        (13, 1079),
        (13, 1082), (39, 1082)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 048 fallida: % relaciones nuevas faltantes',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;
