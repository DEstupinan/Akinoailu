-- ============================================================
-- 028_auditoria_calidad_y_popularidad_68.sql
-- Auditoría de cobertura para perfiles seleccionados de popularidad 68.
-- ============================================================

-- Fuentes oficiales:
-- Rhaenyra Targaryen es reina, heredera nombrada y jinete de dragón.
-- https://press.wbd.com/na/bio/house-dragon-s2-character-descriptions?language_content_entity=en
-- Shoyo Hinata aspira a convertirse en el mejor jugador de voleibol.
-- https://www.viz.com/haikyu
-- Zack Fair es SOLDIER de primera clase y recibe la Buster Sword.
-- https://www.square-enix.com/ffvii/es/games/rebirth/characters/zack-fair/
-- Lightning fue sargento del Cuerpo de Guardianes y combate como personaje jugable.
-- https://na.finalfantasy.com/en/titles/finalfantasy13/

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    -- Rhaenyra: humana, integrante de la realeza, líder y protagonista.
    (4, 1186),
    (40, 1186),
    (3222, 1186),
    (31, 1186),

    -- Hinata: humano, menor, estudiante, deportista y protagonista.
    (4, 1195),
    (14, 1195),
    (1171, 1195),
    (49, 1195),
    (31, 1195),

    -- Zack Fair: humano, militar, protagonista y espadachín.
    (4, 1211),
    (43, 1211),
    (31, 1211),
    (3454, 1211),

    -- Lightning: humana, militar, protagonista y usuaria de espada.
    (4, 1155),
    (43, 1155),
    (31, 1155),
    (3454, 1155)
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (4, 1186), (40, 1186), (3222, 1186), (31, 1186),
        (4, 1195), (14, 1195), (1171, 1195), (49, 1195), (31, 1195),
        (4, 1211), (43, 1211), (31, 1211), (3454, 1211),
        (4, 1155), (43, 1155), (31, 1155), (3454, 1155)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 028 fallida: % relaciones nuevas faltantes',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;
