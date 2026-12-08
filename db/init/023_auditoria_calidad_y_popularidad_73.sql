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
    (37, 601),   -- Doctor Doom: utiliza magia
    (4, 566),    -- Reed Richards: humano
    (44, 566),   -- Reed Richards: científico
    (45, 566),   -- Reed Richards: inventor
    (3244, 566), -- Reed Richards: genio
    (36, 566),   -- Reed Richards: superpoderes
    (4, 535),    -- Joe Gardner: humano
    (57, 535),   -- Joe Gardner: músico
    (74, 535),   -- Joe Gardner: profesor
    (5, 520),    -- Falco Lombardi: ave
    (1527, 520), -- Falco Lombardi: ave antropomórfica
    (4, 523),    -- Frozone: humano
    (36, 523),   -- Frozone: poderes de hielo
    (4, 570),    -- Soldado del Invierno: humano
    (36, 570),   -- Soldado del Invierno: capacidades sobrehumanas
    (4, 572),    -- Suguru Geto: humano
    (36, 572),   -- Suguru Geto: poderes sobrenaturales
    (4, 573),    -- Síndrome: humano
    (45, 573),   -- Síndrome: inventor
    (3244, 573)  -- Síndrome: genio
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
        (4, 601), (39, 601), (40, 601), (37, 601),
        (4, 566), (44, 566), (45, 566), (3244, 566), (36, 566),
        (4, 535), (57, 535), (74, 535),
        (5, 520), (1527, 520), (4, 523), (36, 523),
        (4, 570), (36, 570), (4, 572), (36, 572),
        (4, 573), (45, 573), (3244, 573)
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
