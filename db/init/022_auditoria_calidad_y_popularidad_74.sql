-- ============================================================
-- 022_auditoria_calidad_y_popularidad_74.sql
-- Corrección de redundancias y cobertura de perfiles con popularidad 74.
-- ============================================================

-- Fuentes:
-- Joe Gardner es profesor de música y pianista de jazz:
-- https://www.pixar.com/soul
-- Reed Richards es científico brillante y líder de los Fantastic Four:
-- https://www.marvel.com/characters/Mister-fantastic
-- Falco Lombardi es un ave antropomórfica y piloto de combate:
-- https://play.nintendo.com/themes/friends/star-fox-falco-lombardi/
-- Sly Cooper es un ladrón y mapache antropomórfico:
-- https://store.playstation.com/en-us/concept/10010296
-- Frozone puede crear hielo:
-- https://www.pixar.com/the-incredibles
-- Henry VIII nació en el siglo XV; Plato nació antes de Cristo:
-- https://www.britannica.com/biography/Henry-VIII-king-of-England
-- https://www.britannica.com/biography/Plato
-- La biografía oficial de Mohamed Salah confirma su trayectoria en Egipto:
-- https://www.liverpoolfc.com/team/mens/player/mohamed-salah

BEGIN;

-- La región continental se deduce del país de nacimiento concreto.
DELETE FROM entidad_atributo
WHERE (atributo_id, entidad_id) IN (
    (3625, 502), -- C. Tangana: España
    (3625, 505), -- Christian Bale: Reino Unido
    (3625, 507), -- Cole Palmer: Reino Unido
    (3625, 519), -- Estopa: España
    (3625, 528), -- Harry Kane: Reino Unido
    (3625, 530), -- Henry Cavill: Reino Unido
    (3625, 549), -- Melendi: España
    (3625, 551), -- Mikecrack: España
    (3625, 555), -- Mónica Naranjo: España
    (3625, 559), -- Ousmane Dembélé: Francia
    (3625, 568), -- Rodri: España
    (3625, 577), -- Tom Hiddleston: Reino Unido
    (3625, 581), -- Willyrex: España
    (3626, 571), -- Son Heung-min: Corea del Sur
    (3628, 521)  -- Fernanfloo: El Salvador
);

-- Se conserva la clasificación temporal más precisa (siglo o antes de Cristo).
DELETE FROM entidad_atributo
WHERE (atributo_id, entidad_id) IN (
    (3294, 531), -- Enrique VIII: siglo XV
    (2162, 531), -- Enrique VIII: siglo XV
    (3295, 531), -- Enrique VIII: siglo XV
    (3294, 562), -- Platón: antes de Cristo
    (2162, 562), -- Platón: antes de Cristo
    (3295, 562), -- Platón: antes de Cristo
    (2162, 2820),-- Trotsky: siglo XIX
    (2162, 2945),-- Diego Rivera: siglo XIX
    (2162, 3433) -- Pancho Villa: siglo XIX
);

-- Pancho Villa fue mexicano, no de origen estadounidense.
DELETE FROM entidad_atributo
WHERE (atributo_id, entidad_id) IN (
    (109, 3433)
);

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    (3627, 552), -- Mohamed Salah: nació en África (Egipto)
    (4, 503),    -- Capitán Falcon: humano
    (4, 509),    -- Denji: humano, aunque híbrido con demonio
    (36, 509),   -- Denji: posee poderes sobrenaturales
    (3404, 509), -- Denji: se transforma en Chainsaw Man
    (4, 510),    -- Derek Shepherd: humano
    (73, 510),   -- Derek Shepherd: médico/cirujano
    (4, 516),    -- Edna Moda: humana
    (4, 518),    -- Ellen Ripley: humana
    (5, 520),    -- Falco Lombardi: ave
    (1527, 520), -- Falco Lombardi: animal antropomórfico
    (4, 523),    -- Frozone: humano
    (36, 523),   -- Frozone: superpoderes de hielo
    (4, 533),    -- James Wilson: humano
    (73, 533),   -- James Wilson: médico oncólogo
    (4, 535),    -- Joe Gardner: humano
    (57, 535),   -- Joe Gardner: músico/pianista
    (74, 535),   -- Joe Gardner: profesor
    (4, 544),    -- Maki Zenin: humana
    (3248, 544), -- Maki Zenin: combate cuerpo a cuerpo
    (4, 545),    -- Marth: humano
    (40, 545),   -- Marth: príncipe
    (3454, 545), -- Marth: utiliza espada
    (1527, 569), -- Sly Cooper: mapache antropomórfico
    (3247, 569), -- Sly Cooper: ladrón
    (4, 570),    -- Soldado del Invierno: humano
    (36, 570),   -- Soldado del Invierno: capacidades sobrehumanas
    (4, 572),    -- Suguru Geto: humano
    (36, 572),   -- Suguru Geto: poderes sobrenaturales
    (4, 573),    -- Síndrome: humano
    (45, 573),   -- Síndrome: inventor de tecnología
    (3244, 573), -- Síndrome: genio
    (4, 578),    -- Tony Soprano: humano
    (4, 566),    -- Reed Richards: humano
    (44, 566),   -- Reed Richards: científico
    (45, 566),   -- Reed Richards: inventor
    (3244, 566), -- Reed Richards: genio
    (36, 566)    -- Reed Richards: superpoderes
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
    relaciones_indebidas INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (3627, 552), (4, 503), (4, 509), (36, 509), (3404, 509),
        (4, 510), (73, 510), (4, 516), (4, 518), (5, 520),
        (1527, 520), (4, 523), (36, 523), (4, 533), (73, 533),
        (4, 535), (57, 535), (74, 535), (4, 544), (3248, 544),
        (4, 545), (40, 545), (3454, 545), (1527, 569), (3247, 569),
        (4, 570), (36, 570), (4, 572), (36, 572), (4, 573),
        (45, 573), (3244, 573), (4, 578), (4, 566), (44, 566),
        (45, 566), (3244, 566), (36, 566)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1 FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    SELECT COUNT(*)
    INTO relaciones_indebidas
    FROM (VALUES
        (3625, 502), (3625, 505), (3625, 507), (3625, 519),
        (3625, 528), (3625, 530), (3625, 549), (3625, 551),
        (3625, 555), (3625, 559), (3625, 568), (3625, 577),
        (3625, 581), (3626, 571), (3628, 521),
        (3294, 531), (2162, 531), (3295, 531),
        (3294, 562), (2162, 562), (3295, 562),
        (2162, 2820), (2162, 2945), (2162, 3433),
        (109, 3433)
    ) AS retiradas(atributo_id, entidad_id)
    WHERE EXISTS (
        SELECT 1 FROM entidad_atributo ea
        WHERE ea.atributo_id = retiradas.atributo_id
          AND ea.entidad_id = retiradas.entidad_id
    );

    IF relaciones_faltantes <> 0 OR relaciones_indebidas <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 022 fallida: % relaciones nuevas faltantes y % relaciones retiradas aún presentes',
            relaciones_faltantes, relaciones_indebidas;
    END IF;
END;
$$;

COMMIT;
