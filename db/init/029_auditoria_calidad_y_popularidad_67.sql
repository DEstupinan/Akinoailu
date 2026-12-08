-- ============================================================
-- 029_auditoria_calidad_y_popularidad_67.sql
-- Auditoría de cobertura para perfiles seleccionados de popularidad 67.
-- ============================================================

-- Fuentes:
-- 2B es un androide militar de combate y utiliza espada.
-- https://www.platinumgames.com/works/nier-automata
-- Bellatrix es una bruja, mortífaga y villana.
-- https://www.harrypotter.com/fact-file/characters-and-pets/bellatrix-lestrange
-- Neville es estudiante de Hogwarts, mago y combatiente.
-- https://www.harrypotter.com/fact-file/characters-and-pets/neville-longbottom
-- Newt Scamander es magizoólogo y autor, además de mago.
-- https://www.harrypotter.com/fact-file/characters-and-pets/newt-scamander
-- Professor Layton es arqueólogo, profesor y autoridad en resolución de misterios.
-- https://www.layton.jp/jouki/en-us/
-- Danny Fenton se convierte en un héroe mitad humano y mitad fantasma.
-- https://www.paramountplus.com/shows/danny-phantom/
-- Jimmy Neutron es un niño genio que inventa dispositivos.
-- https://nickelodeonuniverse.com/character/jimmy-neutron/

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    -- 2B: protagonista y combatiente con espada.
    (31, 1212),
    (3454, 1212),

    -- Bellatrix: humana, adulta, antagonista, villana y usuaria de magia.
    (4, 1215),
    (13, 1215),
    (32, 1215),
    (33, 1215),
    (37, 1215),

    -- Neville: humano, estudiante, mago y usuario de la espada de Gryffindor.
    (4, 1275),
    (1171, 1275),
    (37, 1275),
    (3454, 1275),

    -- Newt: humano, adulto y protagonista; ya consta como mago.
    (4, 1276),
    (13, 1276),
    (31, 1276),

    -- Layton: humano, adulto y genio; ya consta como protagonista e investigador.
    (4, 1282),
    (13, 1282),
    (3244, 1282),

    -- Danny Phantom: ser sobrenatural, menor, protagonista, poderoso y volador.
    (6, 1228),
    (14, 1228),
    (31, 1228),
    (36, 1228),
    (101, 1228),

    -- Jimmy Neutron: humano, menor, estudiante, protagonista, inventor y genio.
    (4, 1249),
    (14, 1249),
    (1171, 1249),
    (31, 1249),
    (45, 1249),
    (3244, 1249)
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (31, 1212), (3454, 1212),
        (4, 1215), (13, 1215), (32, 1215), (33, 1215), (37, 1215),
        (4, 1275), (1171, 1275), (37, 1275), (3454, 1275),
        (4, 1276), (13, 1276), (31, 1276),
        (4, 1282), (13, 1282), (3244, 1282),
        (6, 1228), (14, 1228), (31, 1228), (36, 1228), (101, 1228),
        (4, 1249), (14, 1249), (1171, 1249), (31, 1249), (45, 1249), (3244, 1249)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 029 fallida: % relaciones nuevas faltantes',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;
