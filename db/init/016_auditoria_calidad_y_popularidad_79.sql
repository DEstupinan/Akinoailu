-- ============================================================
-- 016_auditoria_calidad_y_popularidad_79.sql
-- Correcciones de calidad en perfiles ya revisados y nueva pasada 79.
--
-- Criterio: priorizar atributos específicos y útiles para distinguir;
-- retirar relaciones erróneas o redundantes cuando ya existe una
-- relación más precisa que responde la misma dimensión.
-- ============================================================

-- Correcciones de calidad en personajes revisados:
-- Justin Bieber nació en Canadá; no corresponde clasificarlo como de
-- origen estadounidense. Su nacimiento en Canadá ya está registrado.
-- Ethan Hunt es agente encubierto de la IMF: se reemplaza el atributo
-- ambiguo de detective/investigador por el específico de espía.
-- John Wick es un asesino profesional; "delincuente" era demasiado
-- genérico y se sustituye por rasgos más descriptivos de su perfil.
-- En Beckham y Lamine se elimina "nació en Europa" cuando ya se conoce
-- el país exacto. En Trump y Bieber se elimina la región continental
-- redundante cuando ya consta el país de nacimiento.

-- Fuentes:
-- Justin Bieber nació en London, Ontario, Canadá:
-- https://www.allmusic.com/artist/justin-bieber-mn0002165952/
-- Ethan Hunt es agente de la IMF:
-- https://www.paramountpictures.com/movies/mission-impossible-rogue-nation
-- John Wick es un exasesino profesional:
-- https://www.youtube.com/watch?v=2AUmvWm5ZDQ
-- John Wick destaca por entrenamiento marcial y armas:
-- https://goldenglobes.com/articles/hitting-hitman-keanu-back-thirds/
-- Darth Vader es un personaje de Star Wars:
-- https://www.starwars.com/databank/darth-vader
-- Apollo Creed es campeón mundial de peso pesado y Adonis sigue sus pasos
-- en el boxeo, según el tráiler oficial de MGM:
-- https://www.youtube.com/watch?v=N__-Apy1NjQ

BEGIN;

DELETE FROM entidad_atributo
WHERE (atributo_id, entidad_id) IN (
    (109, 236),   -- Justin Bieber: origen estadounidense (incorrecto)
    (75, 179),    -- Ethan Hunt: detective/investigador (ambiguo)
    (76, 187),    -- John Wick: delincuente (demasiado genérico)
    (3625, 62),   -- David Beckham: nació en Europa (ya consta Reino Unido)
    (3625, 718),  -- Lamine Yamal: nació en Europa (ya consta España)
    (3229, 46),   -- Donald Trump: región continental (ya consta EE. UU.)
    (3229, 236)   -- Justin Bieber: región continental (ya consta Canadá)
);

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    (3258, 179), -- Ethan Hunt: es o fue espía
    (3219, 187), -- John Wick: asesino profesional
    (3248, 187), -- John Wick: destaca en combate cuerpo a cuerpo
    (3452, 187), -- John Wick: utiliza armas de fuego
    (3172, 13),  -- Darth Vader: aparece en Star Wars
    (2218, 171), -- Apollo Creed: boxeador
    (3259, 171), -- Apollo Creed: padre de Adonis Creed
    (2218, 208)  -- Adonis Creed: boxeador
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

-- Verificación de relaciones añadidas y correcciones de calidad.
DO $$
DECLARE
    relaciones_faltantes INTEGER;
    relaciones_erroneas INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (3258, 179),
        (3219, 187),
        (3248, 187),
        (3452, 187),
        (3172, 13),
        (2218, 171),
        (3259, 171),
        (2218, 208)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    SELECT COUNT(*)
    INTO relaciones_erroneas
    FROM (VALUES
        (109, 236),
        (75, 179),
        (76, 187),
        (3625, 62),
        (3625, 718),
        (3229, 46),
        (3229, 236)
    ) AS retiradas(atributo_id, entidad_id)
    WHERE EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = retiradas.atributo_id
          AND ea.entidad_id = retiradas.entidad_id
    );

    IF relaciones_faltantes <> 0 OR relaciones_erroneas <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 016 fallida: % relaciones nuevas faltantes y % relaciones erróneas aún presentes',
            relaciones_faltantes, relaciones_erroneas;
    END IF;
END;
$$;

COMMIT;
