-- ============================================================
-- 024_auditoria_calidad_y_popularidad_72.sql
-- Auditoría de calidad y cobertura para perfiles de popularidad 72.
-- ============================================================

-- Fuentes:
-- Fito Páez nació en Rosario, Argentina:
-- https://www.fitopaezoficial.com/bio/
-- https://www.rosario.tur.ar/donde-ir/atractivos-particulares/casa-natal-fito
-- Gustavo Cerati nació en Buenos Aires, Argentina:
-- https://www.argentina.gob.ar/node/392490
-- Ryan Gosling nació en London, Ontario, Canadá:
-- https://www.biography.com/actors/ryan-gosling
-- Sadie Sink nació en Brenham, Texas, Estados Unidos:
-- https://www.imdb.com/name/nm5584750/bio/
-- Las especies antropomórficas de Sonic son personajes animales con
-- comportamiento humano; los perfiles oficiales de Nintendo/SEGA:
-- https://sonic.sega.jp/SonicChannel/character/
-- https://www.nintendo.com/us/character/
-- Rocky Balboa es boxeador:
-- https://www.mgm.com/movies/rocky

BEGIN;

-- El país concreto ya identifica la región de nacimiento.
DELETE FROM entidad_atributo
WHERE (atributo_id, entidad_id) IN (
    (3625, 663), -- Adele: Reino Unido
    (3625, 731), -- Millie Bobby Brown: Reino Unido
    (3625, 739), -- Paul McCartney: Reino Unido
    (3625, 747), -- Robert Lewandowski: Polonia
    (3625, 775), -- Zlatan Ibrahimović: Suecia
    (3628, 700), -- Franco de Vita: Venezuela
    (3628, 714), -- JuanSGuarnizo: Colombia
    (3628, 738), -- Pablo Escobar: Colombia
    (3627, 735)  -- Nelson Mandela: Sudáfrica
);

-- Datos no pertinentes o clasificaciones incorrectas.
DELETE FROM entidad_atributo
WHERE (atributo_id, entidad_id) IN (
    (37, 662),  -- Aang domina control elemental, no magia de hechicería
    (65, 763)   -- Steve Jobs fue diseñador industrial, no artista visual
);

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    (1876, 699), -- Fito Páez: nació en Argentina
    (1876, 704), -- Gustavo Cerati: nació en Argentina
    (1868, 752), -- Ryan Gosling: nació en Canadá
    (1860, 754), -- Sadie Sink: nació en Estados Unidos
    (4, 664),    -- Agnes: humana
    (14, 664),   -- Agnes: menor
    (4, 670),    -- Armando Mendoza: humano
    (4, 673),    -- Asta: humano
    (4, 677),    -- Bestia: humano mutante
    (4, 678),    -- Betty la Fea: humana
    (4, 690),    -- Coloso: humano mutante
    (4, 701),    -- Gambito: humano mutante
    (4, 708),    -- Jack Dawson: humano
    (4, 721),    -- Lucy Heartfilia: humana
    (4, 724),    -- Magik: humana mutante
    (4, 730),    -- Miles Morales: humano
    (4, 734),    -- Natsu Dragneel: humano
    (4, 741),    -- Príncipe Encantador: humano
    (4, 749),    -- Rogue: humana mutante
    (4, 750),    -- Rondador Nocturno: humano mutante
    (4, 769),    -- Vector: humano
    (4, 771),    -- Violet Evergarden: humana
    (1527, 679), -- Big the Cat: gato antropomórfico
    (1527, 681), -- Blaze the Cat: gata antropomórfica
    (1527, 692), -- Cream the Rabbit: coneja antropomórfica
    (1527, 717), -- Kitty Patitas Suaves: gata antropomórfica
    (1527, 761), -- Silver the Hedgehog: erizo antropomórfico
    (5, 682),    -- Bowser Jr.: personaje basado en tortuga/reptil
    (1527, 682), -- Bowser Jr.: koopa antropomórfico
    (9, 728),    -- Metal Sonic: robot
    (2218, 748)  -- Rocky Balboa: boxeador
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
    relaciones_indebidas INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (1876, 699), (1876, 704), (1868, 752), (1860, 754),
        (4, 664), (14, 664), (4, 670), (4, 673), (4, 677),
        (4, 678), (4, 690), (4, 701), (4, 708), (4, 721),
        (4, 724), (4, 730), (4, 734), (4, 741), (4, 749),
        (4, 750), (4, 769), (4, 771),
        (1527, 679), (1527, 681), (1527, 692), (1527, 717),
        (1527, 761), (5, 682), (1527, 682), (9, 728), (2218, 748)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1 FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    SELECT COUNT(*)
    INTO relaciones_indebidas
    FROM (VALUES
        (3625, 663), (3625, 731), (3625, 739), (3625, 747),
        (3625, 775), (3628, 700), (3628, 714), (3628, 738),
        (3627, 735), (37, 662), (65, 763)
    ) AS retiradas(atributo_id, entidad_id)
    WHERE EXISTS (
        SELECT 1 FROM entidad_atributo ea
        WHERE ea.atributo_id = retiradas.atributo_id
          AND ea.entidad_id = retiradas.entidad_id
    );

    IF relaciones_faltantes <> 0 OR relaciones_indebidas <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 024 fallida: % relaciones nuevas faltantes y % relaciones retiradas aún presentes',
            relaciones_faltantes, relaciones_indebidas;
    END IF;
END;
$$;

COMMIT;
