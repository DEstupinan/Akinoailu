-- ============================================================
-- 013_enriquecimiento_popularidad_90_89.sql
-- Segunda auditoría focalizada de omisiones en personajes populares.
--
-- Solo se agregan relaciones afirmativas respaldadas por fuentes.
-- Se reutilizan atributos existentes; no se modifica el esquema.
-- ============================================================

-- Diego Maradona (popularidad 97): además de futbolista, fue entrenador.
-- AFA lo identifica como director técnico de Gimnasia (2020).
-- FIFA registra que dirigió a Argentina en Sudáfrica 2010.
-- https://www.afa.com.ar/es_LA/posts/hasta-siempre-diego
-- https://inside.fifa.com/en/news/a-tribute-to-diego-maradona

-- Batman (96): Bruce Wayne dirige Wayne Enterprises.
-- Perfil oficial de DC:
-- https://www.dc.com/characters/batman

-- Darth Vader (95): fue Anakin Skywalker, Caballero Jedi antes de caer al
-- lado oscuro; el atributo pregunta si fue entrenado como Jedi.
-- Databank oficial de Star Wars:
-- https://www.starwars.com/databank/darth-vader

-- Iron Man (93): la biografía oficial de Marvel identifica a Tony Stark
-- como inventor y describe la creación de su armadura.
-- https://cdn.marvel.com/u/prod/marvel/i/pdf/MMRPG_MarvelRivals_20241220.pdf

-- Sonic (92): SEGA lo describe como erizo azul que ayuda a quien está
-- en problemas. Su diseño y comportamiento son antropomórficos.
-- https://www.segasammy.co.jp/en/segasami/85088/

-- Luigi (90): Nintendo lo identifica como hermano menor de Mario y héroe.
-- https://play.nintendo.com/news-tips/tips-tricks/who-is-luigi/
-- https://www.nintendo.com/us/store/products/super-mario-bros-wonder-switch/

-- Donald Trump (90): la Biblioteca Presidencial indica que presentó y
-- produjo The Apprentice, que tiene cinco hijos y que obtuvo la nominación
-- republicana. La relación de partido se conserva como pertenencia histórica.
-- https://www.trumplibrary.gov/trumps/president-donald-j-trump

-- Lamine Yamal (89): el perfil oficial del FC Barcelona indica que puede
-- jugar como extremo derecho.
-- https://www.fcbarcelona.com/en/football/first-team/jugadores/129404/lamine-yamal

-- Sydney Sweeney (89): SXSW la identifica como actriz/productora y acredita
-- su compañía Fifty-Fifty Films; también aparece en los créditos de producción.
-- https://schedule.sxsw.com/2024/events/PP1145921
-- https://schedule.sxsw.com/2024/events/FS17079

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    (56, 14),    -- Diego Maradona: entrenador/director técnico
    (46, 12),    -- Batman: Bruce Wayne es empresario
    (1848, 13),  -- Darth Vader: Anakin fue Jedi
    (45, 21),    -- Iron Man: Tony Stark es inventor
    (1527, 28),  -- Sonic: erizo antropomórfico
    (34, 28),    -- Sonic: héroe
    (3596, 37),  -- Luigi: hermano menor de Mario
    (34, 37),    -- Luigi: héroe
    (67, 46),    -- Donald Trump: presentador de The Apprentice
    (2220, 46),  -- Donald Trump: productor de The Apprentice
    (3259, 46),  -- Donald Trump: padre
    (3533, 46),  -- Donald Trump: afiliación al Partido Republicano
    (3563, 718), -- Lamine Yamal: extremo
    (2220, 766)  -- Sydney Sweeney: productora
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

-- Verificación transaccional: todos los enlaces de esta tanda deben
-- existir al terminar la inserción, incluso al repetir el init.
DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (56, 14),
        (46, 12),
        (1848, 13),
        (45, 21),
        (1527, 28),
        (34, 28),
        (3596, 37),
        (34, 37),
        (67, 46),
        (2220, 46),
        (3259, 46),
        (3533, 46),
        (3563, 718),
        (2220, 766)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Faltan % relaciones del enriquecimiento de popularidad 90-89',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;
