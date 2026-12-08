-- ===== 021_auditoria_redundancias_popularidad_75.sql =====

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


-- ===== 022_auditoria_calidad_y_popularidad_74.sql =====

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


-- ===== 023_auditoria_calidad_y_popularidad_73.sql =====

-- ============================================================
-- 023_auditoria_calidad_y_popularidad_73.sql
-- Corrección de redundancias y cobertura de personajes con popularidad 73.
-- ============================================================

-- Fuentes:
-- Anya es una niña con telepatía; Loid es espía; Yor es asesina:
-- https://spy-family.net/tvseries/
-- https://spy-family.net/tvseries/index.php/jf2026/jf2026/special/special12.php
-- Joe Gardner es profesor de música y pianista de jazz:
-- https://www.pixar.com/soul
-- Reed Richards es un genio científico:
-- https://www.marvel.com/characters/Mister-fantastic
-- Falco Lombardi es un ave antropomórfica y piloto:
-- https://play.nintendo.com/themes/friends/star-fox-falco-lombardi/
-- Sly Cooper es un ladrón:
-- https://store.playstation.com/en-us/concept/10010296
-- Frozone controla el hielo:
-- https://www.pixar.com/the-incredibles
-- Lautaro Martínez nació en Bahía Blanca, Argentina:
-- https://www.inter.it/en/news/lautaro-martinez-birthday-2026
-- Carlos Rivera nació en Huamantla, México:
-- https://carlosrivera.com.mx/bio/
-- Joan Sebastian nació en Juliantla, México y fue compositor:
-- https://joansebastianoficial.com/biografia/
-- Marco Antonio Solís nació en México:
-- https://projects.latimes.com/hollywood/star-walk/marco-antonio-solis/

BEGIN;

-- País/región de nacimiento: mantener el dato específico y evitar
-- preguntas de continente o región que repiten el mismo hecho.
DELETE FROM entidad_atributo
WHERE (atributo_id, entidad_id) IN (
    (3625, 606), -- Florence Pugh: Reino Unido
    (3625, 644)  -- Robert Pattinson: Reino Unido
);

-- Pochita es un demonio/diablo con forma de perro motosierra, no un animal.
DELETE FROM entidad_atributo
WHERE (atributo_id, entidad_id) IN (
    (5, 641)
);

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    (4, 586),    -- Antorcha Humana: humano
    (4, 587),    -- Anya Forger: humana
    (14, 587),   -- Anya: menor
    (36, 587),   -- Anya: superpoderes
    (3418, 587), -- Anya: telepatía/poderes mentales
    (5, 591),    -- Birdo: personaje basado en animal
    (1527, 591), -- Birdo: animal antropomórfico
    (6, 593),    -- Boo (Mario): ser sobrenatural
    (1875, 594), -- Carlos Rivera: nació en México
    (61, 594),   -- Carlos Rivera: actor
    (4, 602),    -- Don Draper: humano
    (4, 603),    -- El Profesor: humano
    (3244, 603), -- El Profesor: genio
    (39, 603),   -- El Profesor: líder del atraco
    (1876, 584), -- Alexis Mac Allister: nació en Argentina
    (1876, 604), -- Enzo Fernández: nació en Argentina
    (1876, 621), -- Julián Álvarez: nació en Argentina
    (1876, 637), -- Paulo Dybala: nació en Argentina
    (1876, 645), -- Rodrigo De Paul: nació en Argentina
    (4, 614),    -- Gru: humano
    (45, 614),   -- Gru: inventor
    (3244, 614), -- Gru: genio
    (1527, 615), -- Isabelle: animal antropomórfico
    (1875, 526), -- Gloria Trevi: nació en México
    (1875, 620), -- Joan Sebastian: nació en México
    (59, 620),   -- Joan Sebastian: compositor
    (61, 620),   -- Joan Sebastian: actor
    (2220, 620), -- Joan Sebastian: productor
    (1875, 632), -- Marco Antonio Solís: nació en México
    (1875, 642), -- Reik: nació en México
    (1860, 639), -- Pepe Aguilar: nació en Estados Unidos
    (4, 629),    -- Loid Forger: humano
    (3258, 629), -- Loid Forger: espía
    (6, 630),    -- Makima: ser sobrenatural
    (32, 630),   -- Makima: antagonista
    (33, 630),   -- Makima: villana
    (3450, 635), -- Neytiri: utiliza arco
    (3248, 635), -- Neytiri: combate cuerpo a cuerpo
    (1527, 650), -- Skipper: animal antropomórfico
    (1527, 657), -- Tom Nook: animal antropomórfico
    (4, 658),    -- Yor Forger: humana
    (3219, 658), -- Yor: asesina entrenada
    (3248, 658), -- Yor: combate cuerpo a cuerpo
    (4, 654),    -- Thomas Shelby: humano
    (13, 654),   -- Thomas Shelby: adulto
    (39, 654),   -- Thomas Shelby: líder
    (43, 654),   -- Thomas Shelby: veterano militar
    (31, 654),   -- Thomas Shelby: protagonista
    (3248, 608), -- Furiosa: combate cuerpo a cuerpo
    (3452, 608), -- Furiosa: utiliza armas de fuego
    (4, 601),    -- Doctor Doom: humano
    (39, 601),   -- Doctor Doom: líder
    (40, 601),   -- Doctor Doom: gobernante de Latveria
    (37, 601)    -- Doctor Doom: utiliza magia
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
    relaciones_indebidas INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (4, 586), (4, 587), (14, 587), (36, 587), (3418, 587),
        (5, 591), (1527, 591), (6, 593), (1875, 594), (61, 594),
        (4, 602), (4, 603), (3244, 603), (39, 603),
        (1876, 584), (1876, 604), (1876, 621), (1876, 637), (1876, 645),
        (4, 614), (45, 614), (3244, 614), (1527, 615),
        (1875, 526), (1875, 620), (59, 620), (61, 620), (2220, 620),
        (1875, 632), (1875, 642), (1860, 639),
        (4, 629), (3258, 629), (6, 630), (32, 630), (33, 630),
        (3450, 635), (3248, 635), (1527, 650), (1527, 657),
        (4, 658), (3219, 658), (3248, 658),
        (4, 654), (13, 654), (39, 654), (43, 654), (31, 654),
        (3248, 608), (3452, 608),
        (4, 601), (39, 601), (40, 601), (37, 601)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1 FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    SELECT COUNT(*)
    INTO relaciones_indebidas
    FROM (VALUES
        (3625, 606),
        (3625, 644),
        (5, 641)
    ) AS retiradas(atributo_id, entidad_id)
    WHERE EXISTS (
        SELECT 1 FROM entidad_atributo ea
        WHERE ea.atributo_id = retiradas.atributo_id
          AND ea.entidad_id = retiradas.entidad_id
    );

    IF relaciones_faltantes <> 0 OR relaciones_indebidas <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 023 fallida: % relaciones nuevas faltantes y % relaciones retiradas aún presentes',
            relaciones_faltantes, relaciones_indebidas;
    END IF;
END;
$$;

COMMIT;


-- ===== 024_auditoria_calidad_y_popularidad_72.sql =====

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


-- ===== 025_auditoria_calidad_y_popularidad_71.sql =====

-- ============================================================
-- 025_auditoria_calidad_y_popularidad_71.sql
-- Auditoría de cobertura y calidad para personajes de popularidad 71.
-- Se priorizan perfiles con pocas relaciones y rasgos distintivos verificables.
-- ============================================================

-- Fuentes oficiales:
-- Happy: Exceed felino, habla y vuela mediante magia.
-- https://www.fairytail100yq.com/character/happy.html
-- Hannah Montana: adolescente, cantante pop con identidad secreta.
-- https://shows.disney.com/hannah-montana
-- Inuyasha y Kagome: medio demonio y estudiante moderna transportada al Japón antiguo.
-- https://www.viz.com/inuyasha
-- Kiyotaka Ayanokoji: protagonista y estudiante de la clase 1-D.
-- https://you-zitsu.com/character.html
-- Lizzie McGuire: protagonista de 13 años y estudiante de secundaria.
-- https://www.disneyplus.com/explore/articles/lizzie-mcguire-anniversary
-- Meliodas: protagonista, capitán de los Siete Pecados Capitales y portador de poder demoníaco.
-- https://archive.kodansha.us/2015/10/27/seven-deadly-sins-character-profiles-part-1/index.html
-- https://kodansha.us/series/the-seven-deadly-sins/volume-37/
-- Roberta Pardo: estudiante adolescente y personaje central de Rebelde.
-- https://www.caracoltv.com/rebelde/personajes
-- Zack Martin: uno de los gemelos protagonistas, de 11 años.
-- https://shows.disney.com/the-suite-life-of-zack-and-cody

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    -- Happy: gato Exceed antropomórfico, parlante y volador.
    (5, 808),
    (1527, 808),
    (3257, 808),
    (101, 808),
    (36, 808),

    -- Hannah Montana: persona humana, adolescente y protagonista con identidad secreta.
    (4, 807),
    (14, 807),
    (31, 807),
    (129, 807),

    -- Inuyasha: medio demonio, combatiente y personaje protagonista con poderes sobrenaturales.
    (6, 811),
    (36, 811),
    (38, 811),
    (31, 811),

    -- Kagome: humana, adolescente, estudiante y viajera temporal protagonista.
    (4, 820),
    (14, 820),
    (31, 820),
    (1171, 820),
    (3457, 820),

    -- Kiyotaka Ayanokoji: humano, adolescente y protagonista.
    (4, 824),
    (14, 824),
    (31, 824),

    -- Lizzie McGuire: humana, adolescente y protagonista.
    (4, 826),
    (14, 826),
    (31, 826),

    -- Meliodas: ser sobrenatural, guerrero, capitán, protagonista e inmortal.
    (6, 832),
    (36, 832),
    (38, 832),
    (31, 832),
    (3222, 832),
    (103, 832),

    -- Roberta Pardo: humana, adolescente y protagonista.
    (4, 846),
    (14, 846),
    (31, 846),

    -- Zack Martin: humano, menor y protagonista.
    (4, 862),
    (14, 862),
    (31, 862)
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (5, 808), (1527, 808), (3257, 808), (101, 808), (36, 808),
        (4, 807), (14, 807), (31, 807), (129, 807),
        (6, 811), (36, 811), (38, 811), (31, 811),
        (4, 820), (14, 820), (31, 820), (1171, 820), (3457, 820),
        (4, 824), (14, 824), (31, 824),
        (4, 826), (14, 826), (31, 826),
        (6, 832), (36, 832), (38, 832), (31, 832), (3222, 832), (103, 832),
        (4, 846), (14, 846), (31, 846),
        (4, 862), (14, 862), (31, 862)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 025 fallida: % relaciones nuevas faltantes',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;


-- ===== 026_auditoria_calidad_y_popularidad_70.sql =====

-- ============================================================
-- 026_auditoria_calidad_y_popularidad_70.sql
-- Auditoría de cobertura para perfiles seleccionados de popularidad 70.
-- Se priorizan personajes con cinco o seis relaciones iniciales.
-- ============================================================

-- Fuentes:
-- Tori Vega es adolescente y estudiante de una escuela de artes escénicas:
-- https://www.paramountpressexpress.com/nickelodeon/shows/victorious/about/
-- Jack Skellington es el Rey Calabaza de Halloween Town:
-- https://movies.disney.com/the-nightmare-before-christmas
-- Sally es una muñeca de trapo cosida:
-- https://www.disneystore.com/characters/disney/sally/
-- Sakura Kinomoto es una estudiante de cuarto grado y Cardcaptor:
-- https://licensing.kodansha.com/title/cardcaptor-sakura/
-- https://ccsakura-official.com/core_sys/images/main/cont/special/paper/vol01.pdf
-- Josh Nichols es estudiante y uno de los dos protagonistas:
-- https://nickelodeon.fandom.com/wiki/Josh_Nichols
-- Freddie Benson es humano y adolescente:
-- https://nickelodeon.fandom.com/wiki/Freddie_Benson
-- Sam Puckett es humana, adolescente y estudiante:
-- https://nickelodeon.fandom.com/wiki/Sam_Puckett

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    -- Josh Nichols: humano, menor, estudiante y protagonista.
    (4, 928),
    (14, 928),
    (1171, 928),
    (31, 928),

    -- Freddie Benson: humano, menor, estudiante y protagonista de iCarly.
    (4, 907),
    (14, 907),
    (1171, 907),
    (31, 907),

    -- Sam Puckett: humana, menor, estudiante y protagonista.
    (4, 971),
    (14, 971),
    (1171, 971),
    (31, 971),

    -- Tori Vega: humana, adolescente, estudiante y protagonista de Victorious.
    (4, 985),
    (14, 985),
    (1171, 985),
    (31, 985),

    -- Jack Skellington: ser sobrenatural, muerto viviente y protagonista.
    (6, 924),
    (3254, 924),
    (31, 924),

    -- Sally fue creada artificialmente como muñeca de trapo.
    (3270, 969),

    -- Sakura Kinomoto: humana, menor, estudiante, protagonista y usuaria de magia.
    (4, 968),
    (14, 968),
    (1171, 968),
    (31, 968),
    (36, 968),
    (37, 968)
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (4, 928), (14, 928), (1171, 928), (31, 928),
        (4, 907), (14, 907), (1171, 907), (31, 907),
        (4, 971), (14, 971), (1171, 971), (31, 971),
        (4, 985), (14, 985), (1171, 985), (31, 985),
        (6, 924), (3254, 924), (31, 924),
        (3270, 969),
        (4, 968), (14, 968), (1171, 968), (31, 968),
        (36, 968), (37, 968)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 026 fallida: % relaciones nuevas faltantes',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;


-- ===== 027_auditoria_calidad_y_popularidad_69.sql =====

-- ============================================================
-- 027_auditoria_calidad_y_popularidad_69.sql
-- Auditoría de cobertura para perfiles seleccionados de popularidad 69.
-- ============================================================

-- Fuentes:
-- He-Man es el defensor de Eternia, identidad heroica de Prince Adam,
-- y utiliza la Power Sword para transformarse.
-- https://creations.mattel.com/pages/explore-masters-of-the-universe
-- Jin Sakai es el protagonista samurái de Ghost of Tsushima.
-- https://www.playstation.com/es-es/games/ghost-of-tsushima/
-- Kevin McCallister tiene ocho años y debe proteger su casa.
-- https://family.20thcenturystudios.com/movies/home-alone
-- Matilda es una niña brillante, estudiante y dotada de poderes extraordinarios.
-- https://roalddahl.com/stories/matilda
-- Sakura/Shaoran: ficha editorial de Cardcaptor Sakura y su etapa escolar.
-- https://licensing.kodansha.com/title/cardcaptor-sakura/
-- https://ccsakura-official.com/core_sys/images/main/cont/special/paper/vol01.pdf

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    -- He-Man: príncipe, héroe protagonista, poder extraordinario e identidad secreta.
    (36, 1027),
    (31, 1027),
    (40, 1027),
    (129, 1027),

    -- Jin Sakai: humano y protagonista; ya consta como guerrero y usuario de espada.
    (4, 1035),
    (31, 1035),

    -- Kevin McCallister: humano; ya consta como menor y protagonista.
    (4, 1041),

    -- Matilda: humana, protagonista, estudiante, genio y con telequinesis.
    (4, 1053),
    (31, 1053),
    (1171, 1053),
    (3244, 1053),
    (36, 1053),
    (3418, 1053),

    -- Shaoran Li: humano, menor y estudiante.
    (4, 1073),
    (14, 1073),
    (1171, 1073)
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (36, 1027), (31, 1027), (40, 1027), (129, 1027),
        (4, 1035), (31, 1035),
        (4, 1041),
        (4, 1053), (31, 1053), (1171, 1053),
        (3244, 1053), (36, 1053), (3418, 1053),
        (4, 1073), (14, 1073), (1171, 1073)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 027 fallida: % relaciones nuevas faltantes',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;


-- ===== 028_auditoria_calidad_y_popularidad_68.sql =====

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
