-- ============================================================
-- 030_auditoria_calidad_y_popularidad_66.sql
-- Auditoría de cobertura para perfiles seleccionados de popularidad 66.
-- ============================================================

-- Fuentes:
-- Buffy es una adolescente que asume el papel de Cazavampiros.
-- https://www.itv.com/presscentre/sites/default/files/2025-03/April-June%20Brochure%202025%20%288%29.pdf
-- CatDog son hermanos siameses, uno gato y otro perro.
-- https://www.paramountplus.com/shows/catdog/
-- E. Honda es luchador profesional de sumo.
-- https://game.capcom.com/cfn/sfv/column-130313?lang=en
-- Juri es agente de S.I.N. y luchadora de Street Fighter.
-- https://news.capcomusa.com/lets/browse/juri-joins-the-street-fighter-v-roster
-- Tate McRae es cantante, compositora y bailarina; nació en Calgary.
-- https://www.sonymusic.co.uk/artist/tate-mcrae/
-- https://www.allmusic.com/artist/tate-mcrae-mn0003902427
-- Zangief es luchador profesional y atleta de combate.
-- https://static.capcom.com/streetfighter/manuals/SFIV_TM_SE_02252009_SML.pdf

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    -- Buffy: humana, adolescente, con poderes sobrenaturales y entrenada para combatir.
    (4, 1318),
    (14, 1318),
    (36, 1318),
    (38, 1318),

    -- CatDog: animal antropomórfico y parlante.
    (1527, 1323),
    (3257, 1323),

    -- E. Honda: humano, adulto y deportista de sumo.
    (4, 1335),
    (13, 1335),
    (49, 1335),

    -- Juri: humana y adulta; ya consta como luchadora y villana.
    (4, 1365),
    (13, 1365),

    -- Tate McRae: compositora, bailarina y nacida en Canadá.
    (59, 1411),
    (60, 1411),
    (1868, 1411),

    -- Zangief: humano y adulto; ya consta como deportista y luchador.
    (4, 1426),
    (13, 1426)
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (4, 1318), (14, 1318), (36, 1318), (38, 1318),
        (1527, 1323), (3257, 1323),
        (4, 1335), (13, 1335), (49, 1335),
        (4, 1365), (13, 1365),
        (59, 1411), (60, 1411), (1868, 1411),
        (4, 1426), (13, 1426)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 030 fallida: % relaciones nuevas faltantes',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;
