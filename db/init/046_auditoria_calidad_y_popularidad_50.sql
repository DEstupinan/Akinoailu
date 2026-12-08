-- ============================================================
-- 046_auditoria_calidad_y_popularidad_50.sql
-- Auditoría de cobertura para perfiles seleccionados de popularidad 50.
-- Cierra el recorrido de popularidad 71–50.
-- ============================================================

-- Fuentes:
-- Helena de Troya es humana y adulta en la tradición mitológica.
-- https://www.britannica.com/topic/Helen-of-Troy-Greek-mythology
-- Luka Dončić es adulto y jugador profesional de baloncesto.
-- https://www.nba.com/player/1629029/luka-doncic/profile
-- Niki Lauda fue piloto de carreras y empresario de aviación.
-- https://www.formula1.com/en/information/drivers-hall-of-fame-niki-lauda.2Ye7VYWdXwhb97ZqLyxvX
-- Perseus es un héroe mitológico humano que derrota a Medusa con armas.
-- https://www.theoi.com/Heros/Perseus.html
-- Odiseo es humano, adulto, rey, guerrero y protagonista de la Odisea.
-- https://www.nationalgeographic.com/history/article/the-odyssey-odysseus-journey
-- El Principito es un niño humano protagonista de la novela de Saint-Exupéry.
-- https://www.lepetitprince.com/en/
-- GLaDOS es la inteligencia artificial antagonista de Portal.
-- https://www.thinkwithportals.com/
-- Andy Roddick es adulto y extenista profesional.
-- https://www.atptour.com/en/players/andy-roddick/r485/bio
-- Anna Kournikova es adulta y extenista profesional.
-- https://www.wtatennis.com/players/110375/anna-kournikova
-- D.Va es una adulta, exjugadora profesional y piloto de un meca.
-- https://overwatch.blizzard.com/es-es/heroes/dva/
-- Guile es un adulto, militar y combatiente con técnicas de energía.
-- https://news.capcomusa.com/2022/06/09/guile-returns-in-street-fighter-6-along-with-his-sonic-swagger/
-- Pep Guardiola es adulto, entrenador y líder de equipos de fútbol.
-- https://www.premierleague.com/en/news/4374003/meet-the-202526-premier-league-clubs-managers
-- Julio Iglesias es adulto, cantante, compositor y actor.
-- https://www.julioiglesias.com/biography/

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    -- Helena de Troya: humana y adulta; ya consta como realeza.
    (4, 3563),
    (13, 3563),

    -- Luka Dončić: adulto; ya consta como baloncestista.
    (13, 3614),

    -- Niki Lauda: adulto, piloto de carreras y empresario.
    (13, 3641),
    (3261, 3641),
    (46, 3641),

    -- Perseus: humano, protagonista y usuario de espada.
    (4, 3645),
    (31, 3645),
    (3454, 3645),

    -- Odiseo: humano, adulto y protagonista.
    (4, 3686),
    (13, 3686),
    (31, 3686),

    -- El Principito: humano; ya consta como menor y protagonista.
    (4, 3534),

    -- GLaDOS: antagonista; ya consta como robot, villana y genio.
    (32, 3547),

    -- Andy Roddick: adulto; ya consta como tenista.
    (13, 3493),

    -- Anna Kournikova: adulta; ya consta como tenista.
    (13, 3494),

    -- D.Va: adulta, heroína y usuaria de armamento.
    (13, 3521),
    (34, 3521),
    (3451, 3521),
    (3452, 3521),

    -- Guile: adulto y con técnicas de energía extraordinarias.
    (13, 3557),
    (36, 3557),

    -- Pep Guardiola: adulto y líder; ya consta como entrenador.
    (13, 3586),
    (39, 3586),

    -- Julio Iglesias: adulto, compositor y actor, además de cantante.
    (13, 3590),
    (59, 3590),
    (61, 3590)
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (4, 3563), (13, 3563),
        (13, 3614),
        (13, 3641), (3261, 3641), (46, 3641),
        (4, 3645), (31, 3645), (3454, 3645),
        (4, 3686), (13, 3686), (31, 3686),
        (4, 3534),
        (32, 3547),
        (13, 3493),
        (13, 3494),
        (13, 3521), (34, 3521), (3451, 3521), (3452, 3521),
        (13, 3557), (36, 3557),
        (13, 3586), (39, 3586),
        (13, 3590), (59, 3590), (61, 3590)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 046 fallida: % relaciones nuevas faltantes',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;
