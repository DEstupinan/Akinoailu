-- ============================================================
-- 032_auditoria_calidad_y_popularidad_64.sql
-- Auditoría de cobertura para perfiles seleccionados de popularidad 64.
-- ============================================================

-- Fuentes:
-- Ahsoka es una ex-Jedi, líder, guerrera y usuaria de sables de luz.
-- https://www.starwars.com/databank/ahsoka-tano
-- Din Djarin es humano, cazarrecompensas y experto en combate y armas.
-- https://www.starwars.com/databank/the-mandalorian/
-- Hanzo es un adulto, arquero y asesino entrenado.
-- https://overwatch.blizzard.com/en-us/heroes/hanzo/
-- Polar (Ice Bear) es un oso antropomórfico protagonista que habla y domina artes marciales.
-- https://www.cartoonnetwork.com/ (serie We Bare Bears)
-- https://www.youtube.com/watch?v=9OkNDho8kqw
-- Thorin es el rey bajo la Montaña y líder de los enanos.
-- https://www.youtube.com/watch?v=k3Jl86HCoBE
-- Widowmaker es una adulta, asesina profesional y francotiradora.
-- https://overwatch.blizzard.com/en-us/heroes/widowmaker/
-- Arwen pertenece a la realeza élfica y renuncia a su inmortalidad.
-- https://www.theonering.net/torwp/2010/12/29/41422-character-profile-thorin-oakenshield/

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    -- Ahsoka: líder, guerrera, poderosa y usuaria de sables de luz.
    (39, 1593),
    (38, 1593),
    (36, 1593),
    (3454, 1593),
    (31, 1593),

    -- Din Djarin: humano, combatiente, protagonista y usuario de armas de fuego.
    (4, 1614),
    (38, 1614),
    (3452, 1614),
    (31, 1614),

    -- Hanzo: humano, adulto y asesino entrenado; ya constan arco y combate.
    (4, 1628),
    (13, 1628),
    (3219, 1628),

    -- Polar: animal parlante, combatiente y protagonista.
    (3257, 1670),
    (38, 1670),
    (31, 1670),

    -- Thorin: realeza, líder, guerrero, protagonista y usuario de armas.
    (40, 1691),
    (39, 1691),
    (38, 1691),
    (31, 1691),
    (3451, 1691),

    -- Widowmaker: humana, adulta, asesina profesional y francotiradora.
    (4, 1696),
    (13, 1696),
    (3219, 1696),
    (3452, 1696),

    -- Arwen: miembro de la realeza y longeva/inmortal por su naturaleza élfica.
    (40, 1600),
    (103, 1600)
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (39, 1593), (38, 1593), (36, 1593), (3454, 1593), (31, 1593),
        (4, 1614), (38, 1614), (3452, 1614), (31, 1614),
        (4, 1628), (13, 1628), (3219, 1628),
        (3257, 1670), (38, 1670), (31, 1670),
        (40, 1691), (39, 1691), (38, 1691), (31, 1691), (3451, 1691),
        (4, 1696), (13, 1696), (3219, 1696), (3452, 1696),
        (40, 1600), (103, 1600)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 032 fallida: % relaciones nuevas faltantes',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;
