-- ============================================================
-- 026_auditoria_calidad_y_popularidad_70.sql
-- Auditoría de cobertura para perfiles seleccionados de popularidad 70.
-- Se priorizan personajes con cinco o seis relaciones iniciales.
-- ============================================================

-- Fuentes:
-- Tori Vega es adolescente y estudiante de una escuela de artes escénicas:
-- https://www.paramountpressexpress.com/nickelodeon/shows/victorious/about/
-- Jack Skellington es el Rey Calabaza de Halloween Town:
-- https://movies.disney.com/the-nightmare-before-christmas
-- Sally es una muñeca de trapo cosida:
-- https://www.disneystore.com/characters/disney/sally/
-- Sakura Kinomoto es una estudiante de cuarto grado y Cardcaptor:
-- https://licensing.kodansha.com/title/cardcaptor-sakura/
-- https://ccsakura-official.com/core_sys/images/main/cont/special/paper/vol01.pdf
-- Josh Nichols es estudiante y uno de los dos protagonistas:
-- https://nickelodeon.fandom.com/wiki/Josh_Nichols
-- Freddie Benson es humano y adolescente:
-- https://nickelodeon.fandom.com/wiki/Freddie_Benson
-- Sam Puckett es humana, adolescente y estudiante:
-- https://nickelodeon.fandom.com/wiki/Sam_Puckett

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    -- Josh Nichols: humano, menor, estudiante y protagonista.
    (4, 928),
    (14, 928),
    (1171, 928),
    (31, 928),

    -- Freddie Benson: humano, menor, estudiante y protagonista de iCarly.
    (4, 907),
    (14, 907),
    (1171, 907),
    (31, 907),

    -- Sam Puckett: humana, menor, estudiante y protagonista.
    (4, 971),
    (14, 971),
    (1171, 971),
    (31, 971),

    -- Tori Vega: humana, adolescente, estudiante y protagonista de Victorious.
    (4, 985),
    (14, 985),
    (1171, 985),
    (31, 985),

    -- Jack Skellington: ser sobrenatural, muerto viviente y protagonista.
    (6, 924),
    (3254, 924),
    (31, 924),

    -- Sally fue creada artificialmente como muñeca de trapo.
    (3270, 969),

    -- Sakura Kinomoto: humana, menor, estudiante, protagonista y usuaria de magia.
    (4, 968),
    (14, 968),
    (1171, 968),
    (31, 968),
    (36, 968),
    (37, 968)
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (4, 928), (14, 928), (1171, 928), (31, 928),
        (4, 907), (14, 907), (1171, 907), (31, 907),
        (4, 971), (14, 971), (1171, 971), (31, 971),
        (4, 985), (14, 985), (1171, 985), (31, 985),
        (6, 924), (3254, 924), (31, 924),
        (3270, 969),
        (4, 968), (14, 968), (1171, 968), (31, 968),
        (36, 968), (37, 968)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 026 fallida: % relaciones nuevas faltantes',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;
