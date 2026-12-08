-- ============================================================
-- 035_auditoria_calidad_y_popularidad_61.sql
-- Auditoría de cobertura para perfiles seleccionados de popularidad 61.
-- ============================================================

-- Fuentes:
-- Chespirito fue escritor, guionista, compositor, actor, director y productor.
-- https://chespirito.com/quien-es-roberto-gomez-bolanos/?lang=es-es
-- Don Francisco es un presentador chileno de televisión.
-- https://www.paho.org/en/champions-health/mario-kreutzberger-don-francisco
-- Ken es uno de los personajes centrales de Barbie.
-- https://www.barbie-themovie.com/synopsis/
-- Sharpay es alumna de East High y figura central del club de teatro.
-- https://www.disneyplus.com/explore/articles/high-school-musical-anniversary
-- Billy Batson es un niño de 14 años que se transforma en Shazam.
-- https://www.dc.com/characters/shazam
-- Soap MacTavish es operador de fuerzas especiales y experto en combate.
-- https://www.callofduty.com/uk/en/blog/2022/10/call-of-duty-modern-warfare-II-campaign-early-access-launch-overview
-- Steve Irwin fue adulto, presentador y fundador de una organización de conservación.
-- https://australiazoo.com.au/about-us/the-irwins/steve/
-- Troy Bolton es estudiante, capitán de baloncesto y cantante.
-- https://www.disneyplus.com/explore/articles/high-school-musical-anniversary

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    -- Chespirito: guionista, escritor, director, productor y compositor.
    (3536, 1990),
    (63, 1990),
    (62, 1990),
    (2220, 1990),
    (59, 1990),

    -- Don Francisco: humano; ya consta como presentador y persona real.
    (4, 2000),

    -- Ken: adulto y protagonista de Barbie.
    (13, 2037),
    (31, 2037),

    -- Sharpay: humana, menor, estudiante, cantante y actriz.
    (4, 2074),
    (14, 2074),
    (1171, 2074),
    (58, 2074),
    (61, 2074),

    -- Shazam: Billy Batson es humano, menor, protagonista y tiene poderes e identidad secreta.
    (4, 2076),
    (14, 2076),
    (31, 2076),
    (36, 2076),
    (129, 2076),

    -- Soap MacTavish: adulto, combatiente y protagonista.
    (13, 2079),
    (38, 2079),
    (31, 2079),

    -- Steve Irwin: adulto y fundador/líder de Wildlife Warriors.
    (13, 2082),
    (39, 2082),

    -- Troy Bolton: humano, menor, estudiante, protagonista, deportista y cantante.
    (4, 2088),
    (14, 2088),
    (1171, 2088),
    (31, 2088),
    (49, 2088),
    (58, 2088)
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (3536, 1990), (63, 1990), (62, 1990), (2220, 1990), (59, 1990),
        (4, 2000),
        (13, 2037), (31, 2037),
        (4, 2074), (14, 2074), (1171, 2074), (58, 2074), (61, 2074),
        (4, 2076), (14, 2076), (31, 2076), (36, 2076), (129, 2076),
        (13, 2079), (38, 2079), (31, 2079),
        (13, 2082), (39, 2082),
        (4, 2088), (14, 2088), (1171, 2088), (31, 2088), (49, 2088), (58, 2088)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 035 fallida: % relaciones nuevas faltantes',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;
