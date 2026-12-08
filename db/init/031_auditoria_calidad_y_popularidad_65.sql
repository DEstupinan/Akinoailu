-- ============================================================
-- 031_auditoria_calidad_y_popularidad_65.sql
-- Auditoría de cobertura para perfiles seleccionados de popularidad 65.
-- ============================================================

-- Fuentes:
-- Jax es un militar con brazos cibernéticos; Sonya es oficial de Fuerzas Especiales.
-- https://www.mortalkombatwarehouse.com/mkx/jax/
-- https://mk30.mortalkombat.com/es-es/roster/sonya-blade
-- Mai es una kunoichi que usa abanicos como armas.
-- https://www.snk-corp.co.jp/us/games/kof-xv/characters/characters_mai.php
-- Qui-Gon es un Maestro Jedi, estudioso de la Fuerza y usuario de sable de luz.
-- https://www.starwars.com/databank/qui-gon-jinn/
-- Lewis Capaldi es compositor y nació en Glasgow, Escocia.
-- https://www.allmusic.com/artist/lewis-capaldi-mn0003640168
-- Michael Scofield es ingeniero estructural y protagonista de Prison Break.
-- https://www.netflix.com/tudum/articles/prison-break-release-date-news

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    -- Jax Briggs: humano, adulto, militar, combatiente y usuario de prótesis.
    (4, 1489),
    (13, 1489),
    (43, 1489),
    (38, 1489),
    (3448, 1489),

    -- Sonya Blade: humana, adulta, oficial militar y combatiente.
    (4, 1571),
    (13, 1571),
    (43, 1571),
    (38, 1571),

    -- Mai Shiranui: humana, adulta, ninja y combatiente que usa armas.
    (4, 1520),
    (13, 1520),
    (38, 1520),
    (3451, 1520),

    -- Qui-Gon Jinn: humano, adulto, Jedi, combatiente y usuario de la Fuerza/sable.
    (4, 1548),
    (13, 1548),
    (36, 1548),
    (38, 1548),
    (3454, 1548),

    -- Lewis Capaldi: compositor y nacido en Reino Unido.
    (59, 1512),
    (1861, 1512),

    -- Michael Scofield: humano y protagonista; ya constan su genio y condición de prisionero.
    (4, 1527),
    (31, 1527)
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (4, 1489), (13, 1489), (43, 1489), (38, 1489), (3448, 1489),
        (4, 1571), (13, 1571), (43, 1571), (38, 1571),
        (4, 1520), (13, 1520), (38, 1520), (3451, 1520),
        (4, 1548), (13, 1548), (36, 1548), (38, 1548), (3454, 1548),
        (59, 1512), (1861, 1512),
        (4, 1527), (31, 1527)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 031 fallida: % relaciones nuevas faltantes',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;
