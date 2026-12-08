-- ============================================================
-- 025_auditoria_calidad_y_popularidad_71.sql
-- Auditoría de cobertura y calidad para personajes de popularidad 71.
-- Se priorizan perfiles con pocas relaciones y rasgos distintivos verificables.
-- ============================================================

-- Fuentes oficiales:
-- Happy: Exceed felino, habla y vuela mediante magia.
-- https://www.fairytail100yq.com/character/happy.html
-- Hannah Montana: adolescente, cantante pop con identidad secreta.
-- https://shows.disney.com/hannah-montana
-- Inuyasha y Kagome: medio demonio y estudiante moderna transportada al Japón antiguo.
-- https://www.viz.com/inuyasha
-- Kiyotaka Ayanokoji: protagonista y estudiante de la clase 1-D.
-- https://you-zitsu.com/character.html
-- Lizzie McGuire: protagonista de 13 años y estudiante de secundaria.
-- https://www.disneyplus.com/explore/articles/lizzie-mcguire-anniversary
-- Meliodas: protagonista, capitán de los Siete Pecados Capitales y portador de poder demoníaco.
-- https://archive.kodansha.us/2015/10/27/seven-deadly-sins-character-profiles-part-1/index.html
-- https://kodansha.us/series/the-seven-deadly-sins/volume-37/
-- Roberta Pardo: estudiante adolescente y personaje central de Rebelde.
-- https://www.caracoltv.com/rebelde/personajes
-- Zack Martin: uno de los gemelos protagonistas, de 11 años.
-- https://shows.disney.com/the-suite-life-of-zack-and-cody

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    -- Happy: gato Exceed antropomórfico, parlante y volador.
    (5, 808),
    (1527, 808),
    (3257, 808),
    (101, 808),
    (36, 808),

    -- Hannah Montana: persona humana, adolescente y protagonista con identidad secreta.
    (4, 807),
    (14, 807),
    (31, 807),
    (129, 807),

    -- Inuyasha: medio demonio, combatiente y personaje protagonista con poderes sobrenaturales.
    (6, 811),
    (36, 811),
    (38, 811),
    (31, 811),

    -- Kagome: humana, adolescente, estudiante y viajera temporal protagonista.
    (4, 820),
    (14, 820),
    (31, 820),
    (1171, 820),
    (3457, 820),

    -- Kiyotaka Ayanokoji: humano, adolescente y protagonista.
    (4, 824),
    (14, 824),
    (31, 824),

    -- Lizzie McGuire: humana, adolescente y protagonista.
    (4, 826),
    (14, 826),
    (31, 826),

    -- Meliodas: ser sobrenatural, guerrero, capitán, protagonista e inmortal.
    (6, 832),
    (36, 832),
    (38, 832),
    (31, 832),
    (3222, 832),
    (103, 832),

    -- Roberta Pardo: humana, adolescente y protagonista.
    (4, 846),
    (14, 846),
    (31, 846),

    -- Zack Martin: humano, menor y protagonista.
    (4, 862),
    (14, 862),
    (31, 862)
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (5, 808), (1527, 808), (3257, 808), (101, 808), (36, 808),
        (4, 807), (14, 807), (31, 807), (129, 807),
        (6, 811), (36, 811), (38, 811), (31, 811),
        (4, 820), (14, 820), (31, 820), (1171, 820), (3457, 820),
        (4, 824), (14, 824), (31, 824),
        (4, 826), (14, 826), (31, 826),
        (6, 832), (36, 832), (38, 832), (31, 832), (3222, 832), (103, 832),
        (4, 846), (14, 846), (31, 846),
        (4, 862), (14, 862), (31, 862)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 025 fallida: % relaciones nuevas faltantes',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;
