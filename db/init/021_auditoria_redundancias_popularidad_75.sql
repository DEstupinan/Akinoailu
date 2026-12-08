-- ============================================================
-- 021_auditoria_redundancias_popularidad_75.sql
-- Depuración de redundancias temporales y geográficas en perfiles 75.
-- ============================================================

-- Fuentes:
-- Cleopatra nació en Alejandría, Egipto, antes de Cristo:
-- https://www.britannica.com/biography/Cleopatra-queen-of-Egypt
-- Isaac Newton nació en Inglaterra en el siglo XVII:
-- https://www.britannica.com/biography/Isaac-Newton
-- Julio César nació en Roma antes de Cristo:
-- https://www.britannica.com/biography/Julius-Caesar-Roman-ruler
-- Beethoven nació en Bonn, Alemania:
-- https://www.britannica.com/biography/Ludwig-van-Beethoven
-- Mozart nació en Salzburgo, Austria:
-- https://www.britannica.com/biography/Wolfgang-Amadeus-Mozart
-- Los perfiles de Aitana, Bisbal, DjMariio, Serrat, Sabina, Perales,
-- Bellingham, Alborán, Pedri, Raphael y Tom Holland ya tienen país
-- de nacimiento europeo, por lo que se retira la región continente.

BEGIN;

-- Un país de nacimiento concreto hace redundante la pregunta
-- genérica "¿Nació en Europa?" en estos perfiles.
DELETE FROM entidad_atributo
WHERE (atributo_id, entidad_id) IN (
    (3625, 380), -- Aitana: España
    (3625, 395), -- Benedict Cumberbatch: Reino Unido
    (3625, 410), -- David Bisbal: España
    (3625, 413), -- DjMariio: España
    (3625, 430), -- Isaac Newton: Reino Unido
    (3625, 435), -- Joan Manuel Serrat: España
    (3625, 436), -- Joaquín Sabina: España
    (3625, 438), -- José Luis Perales: España
    (3625, 439), -- Jude Bellingham: Reino Unido
    (3625, 440), -- Julio César: Italia
    (3625, 445), -- Beethoven: Alemania
    (3625, 459), -- Pablo Alborán: España
    (3625, 461), -- Pedri: España
    (3625, 465), -- Raphael: España
    (3625, 483), -- TheGrefg: España
    (3625, 486), -- Tom Holland: Reino Unido
    (3625, 490)  -- Mozart: Austria
);

-- Las preguntas "antes de 1900" y "antes de 1800" se solapan
-- completamente con un siglo específico o con "antes de Cristo".
DELETE FROM entidad_atributo
WHERE (atributo_id, entidad_id) IN (
    (2162, 403), -- Cleopatra: antes de Cristo
    (3295, 403), -- Cleopatra: antes de Cristo
    (2162, 430), -- Newton: siglo XVII
    (3295, 430), -- Newton: siglo XVII
    (2162, 440), -- Julio César: antes de Cristo
    (3295, 440), -- Julio César: antes de Cristo
    (2162, 445), -- Beethoven: siglo XVIII
    (3295, 445), -- Beethoven: siglo XVIII
    (2162, 490), -- Mozart: siglo XVIII
    (3295, 490)  -- Mozart: siglo XVIII
);

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    (3296, 403), -- Cleopatra: nació antes de Cristo
    (3627, 403), -- Cleopatra: nació en África
    (3296, 440)  -- Julio César: nació antes de Cristo
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
    relaciones_indebidas INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (3296, 403),
        (3627, 403),
        (3296, 440)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1 FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    SELECT COUNT(*)
    INTO relaciones_indebidas
    FROM (VALUES
        (3625, 380), (3625, 395), (3625, 410), (3625, 413),
        (3625, 430), (3625, 435), (3625, 436), (3625, 438),
        (3625, 439), (3625, 440), (3625, 445), (3625, 459),
        (3625, 461), (3625, 465), (3625, 483), (3625, 486),
        (3625, 490),
        (2162, 403), (3295, 403),
        (2162, 430), (3295, 430),
        (2162, 440), (3295, 440),
        (2162, 445), (3295, 445),
        (2162, 490), (3295, 490)
    ) AS retiradas(atributo_id, entidad_id)
    WHERE EXISTS (
        SELECT 1 FROM entidad_atributo ea
        WHERE ea.atributo_id = retiradas.atributo_id
          AND ea.entidad_id = retiradas.entidad_id
    );

    IF relaciones_faltantes <> 0 OR relaciones_indebidas <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 021 fallida: % relaciones nuevas faltantes y % relaciones redundantes aún presentes',
            relaciones_faltantes, relaciones_indebidas;
    END IF;
END;
$$;

COMMIT;
