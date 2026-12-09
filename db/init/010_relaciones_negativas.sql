-- ============================================================
-- 010_relaciones_negativas.sql
-- Primer lote de relaciones negativas explícitas del catálogo.
--
-- Cobertura: entidades 1 a 50 de la secuencia original del catálogo.
-- Se incorporan exactamente siete valores FALSE por personaje.
--
-- Criterios:
-- - Se niega el valor complementario de REAL/FICTICIO y MASCULINO/FEMENINO.
-- - Se niega ADULTO/MENOR solo cuando el perfil ya tiene uno definido.
-- - Las negativas restantes se seleccionan de clasificaciones de naturaleza
--   incompatibles con la clasificación positiva conocida del personaje.
--
-- No se convierten ausencias históricas en FALSE. El resto del catálogo sigue
-- siendo DESCONOCIDO hasta que una relación negativa se verifique expresamente.
-- ============================================================

BEGIN;

CREATE TEMP TABLE lote_relaciones_negativas (
    atributo_id INT NOT NULL,
    entidad_id  INT NOT NULL,
    PRIMARY KEY (atributo_id, entidad_id)
) ON COMMIT DROP;

INSERT INTO lote_relaciones_negativas (atributo_id, entidad_id)
VALUES
    (2, 1), -- Cristiano Ronaldo: es_personaje_ficticio
    (12, 1), -- Cristiano Ronaldo: es_femenino
    (5, 1), -- Cristiano Ronaldo: es_animal
    (9, 1), -- Cristiano Ronaldo: es_robot
    (10, 1), -- Cristiano Ronaldo: es_alienigena
    (7, 1), -- Cristiano Ronaldo: es_deidad
    (1177, 1), -- Cristiano Ronaldo: es_brujo_o_bruja
    (1, 2), -- Goku (Dragon Ball): es_persona_real
    (12, 2), -- Goku (Dragon Ball): es_femenino
    (4, 2), -- Goku (Dragon Ball): es_humano
    (5, 2), -- Goku (Dragon Ball): es_animal
    (9, 2), -- Goku (Dragon Ball): es_robot
    (7, 2), -- Goku (Dragon Ball): es_deidad
    (1177, 2), -- Goku (Dragon Ball): es_brujo_o_bruja
    (2, 3), -- Lionel Messi: es_personaje_ficticio
    (12, 3), -- Lionel Messi: es_femenino
    (5, 3), -- Lionel Messi: es_animal
    (9, 3), -- Lionel Messi: es_robot
    (10, 3), -- Lionel Messi: es_alienigena
    (7, 3), -- Lionel Messi: es_deidad
    (1177, 3), -- Lionel Messi: es_brujo_o_bruja
    (1, 4), -- Mario (Super Mario): es_persona_real
    (12, 4), -- Mario (Super Mario): es_femenino
    (14, 4), -- Mario (Super Mario): es_menor
    (5, 4), -- Mario (Super Mario): es_animal
    (9, 4), -- Mario (Super Mario): es_robot
    (10, 4), -- Mario (Super Mario): es_alienigena
    (7, 4), -- Mario (Super Mario): es_deidad
    (1, 5), -- Pikachu (Pokémon): es_persona_real
    (12, 5), -- Pikachu (Pokémon): es_femenino
    (4, 5), -- Pikachu (Pokémon): es_humano
    (9, 5), -- Pikachu (Pokémon): es_robot
    (10, 5), -- Pikachu (Pokémon): es_alienigena
    (7, 5), -- Pikachu (Pokémon): es_deidad
    (1177, 5), -- Pikachu (Pokémon): es_brujo_o_bruja
    (1, 6), -- Harry Potter: es_persona_real
    (12, 6), -- Harry Potter: es_femenino
    (13, 6), -- Harry Potter: es_adulto
    (5, 6), -- Harry Potter: es_animal
    (9, 6), -- Harry Potter: es_robot
    (10, 6), -- Harry Potter: es_alienigena
    (7, 6), -- Harry Potter: es_deidad
    (1, 7), -- Naruto Uzumaki: es_persona_real
    (12, 7), -- Naruto Uzumaki: es_femenino
    (5, 7), -- Naruto Uzumaki: es_animal
    (9, 7), -- Naruto Uzumaki: es_robot
    (10, 7), -- Naruto Uzumaki: es_alienigena
    (7, 7), -- Naruto Uzumaki: es_deidad
    (1177, 7), -- Naruto Uzumaki: es_brujo_o_bruja
    (2, 8), -- Michael Jackson: es_personaje_ficticio
    (12, 8), -- Michael Jackson: es_femenino
    (5, 8), -- Michael Jackson: es_animal
    (9, 8), -- Michael Jackson: es_robot
    (10, 8), -- Michael Jackson: es_alienigena
    (7, 8), -- Michael Jackson: es_deidad
    (1177, 8), -- Michael Jackson: es_brujo_o_bruja
    (1, 9), -- Mickey Mouse: es_persona_real
    (12, 9), -- Mickey Mouse: es_femenino
    (4, 9), -- Mickey Mouse: es_humano
    (9, 9), -- Mickey Mouse: es_robot
    (10, 9), -- Mickey Mouse: es_alienigena
    (7, 9), -- Mickey Mouse: es_deidad
    (1177, 9), -- Mickey Mouse: es_brujo_o_bruja
    (1, 10), -- Monkey D. Luffy: es_persona_real
    (12, 10), -- Monkey D. Luffy: es_femenino
    (5, 10), -- Monkey D. Luffy: es_animal
    (9, 10), -- Monkey D. Luffy: es_robot
    (10, 10), -- Monkey D. Luffy: es_alienigena
    (7, 10), -- Monkey D. Luffy: es_deidad
    (1177, 10), -- Monkey D. Luffy: es_brujo_o_bruja
    (1, 11), -- Spider-Man: es_persona_real
    (12, 11), -- Spider-Man: es_femenino
    (5, 11), -- Spider-Man: es_animal
    (9, 11), -- Spider-Man: es_robot
    (10, 11), -- Spider-Man: es_alienigena
    (7, 11), -- Spider-Man: es_deidad
    (1177, 11), -- Spider-Man: es_brujo_o_bruja
    (1, 12), -- Batman: es_persona_real
    (12, 12), -- Batman: es_femenino
    (5, 12), -- Batman: es_animal
    (9, 12), -- Batman: es_robot
    (10, 12), -- Batman: es_alienigena
    (7, 12), -- Batman: es_deidad
    (1177, 12), -- Batman: es_brujo_o_bruja
    (1, 13), -- Darth Vader: es_persona_real
    (12, 13), -- Darth Vader: es_femenino
    (5, 13), -- Darth Vader: es_animal
    (9, 13), -- Darth Vader: es_robot
    (10, 13), -- Darth Vader: es_alienigena
    (7, 13), -- Darth Vader: es_deidad
    (1177, 13), -- Darth Vader: es_brujo_o_bruja
    (2, 14), -- Diego Maradona: es_personaje_ficticio
    (12, 14), -- Diego Maradona: es_femenino
    (5, 14), -- Diego Maradona: es_animal
    (9, 14), -- Diego Maradona: es_robot
    (10, 14), -- Diego Maradona: es_alienigena
    (7, 14), -- Diego Maradona: es_deidad
    (1177, 14), -- Diego Maradona: es_brujo_o_bruja
    (1, 15), -- Homer Simpson: es_persona_real
    (12, 15), -- Homer Simpson: es_femenino
    (14, 15), -- Homer Simpson: es_menor
    (5, 15), -- Homer Simpson: es_animal
    (9, 15), -- Homer Simpson: es_robot
    (10, 15), -- Homer Simpson: es_alienigena
    (7, 15), -- Homer Simpson: es_deidad
    (2, 16), -- Michael Jordan: es_personaje_ficticio
    (12, 16), -- Michael Jordan: es_femenino
    (5, 16), -- Michael Jordan: es_animal
    (9, 16), -- Michael Jordan: es_robot
    (10, 16), -- Michael Jordan: es_alienigena
    (7, 16), -- Michael Jordan: es_deidad
    (1177, 16), -- Michael Jordan: es_brujo_o_bruja
    (2, 17), -- Pelé: es_personaje_ficticio
    (12, 17), -- Pelé: es_femenino
    (5, 17), -- Pelé: es_animal
    (9, 17), -- Pelé: es_robot
    (10, 17), -- Pelé: es_alienigena
    (7, 17), -- Pelé: es_deidad
    (1177, 17), -- Pelé: es_brujo_o_bruja
    (1, 18), -- Superman: es_persona_real
    (12, 18), -- Superman: es_femenino
    (4, 18), -- Superman: es_humano
    (5, 18), -- Superman: es_animal
    (9, 18), -- Superman: es_robot
    (7, 18), -- Superman: es_deidad
    (1177, 18), -- Superman: es_brujo_o_bruja
    (2, 19), -- Taylor Swift: es_personaje_ficticio
    (11, 19), -- Taylor Swift: es_masculino
    (5, 19), -- Taylor Swift: es_animal
    (9, 19), -- Taylor Swift: es_robot
    (10, 19), -- Taylor Swift: es_alienigena
    (7, 19), -- Taylor Swift: es_deidad
    (1177, 19), -- Taylor Swift: es_brujo_o_bruja
    (1, 20), -- Vegeta (Dragon Ball): es_persona_real
    (12, 20), -- Vegeta (Dragon Ball): es_femenino
    (4, 20), -- Vegeta (Dragon Ball): es_humano
    (5, 20), -- Vegeta (Dragon Ball): es_animal
    (9, 20), -- Vegeta (Dragon Ball): es_robot
    (7, 20), -- Vegeta (Dragon Ball): es_deidad
    (1177, 20), -- Vegeta (Dragon Ball): es_brujo_o_bruja
    (1, 21), -- Iron Man: es_persona_real
    (12, 21), -- Iron Man: es_femenino
    (5, 21), -- Iron Man: es_animal
    (9, 21), -- Iron Man: es_robot
    (10, 21), -- Iron Man: es_alienigena
    (7, 21), -- Iron Man: es_deidad
    (1177, 21), -- Iron Man: es_brujo_o_bruja
    (2, 22), -- Kylian Mbappé: es_personaje_ficticio
    (12, 22), -- Kylian Mbappé: es_femenino
    (5, 22), -- Kylian Mbappé: es_animal
    (9, 22), -- Kylian Mbappé: es_robot
    (10, 22), -- Kylian Mbappé: es_alienigena
    (7, 22), -- Kylian Mbappé: es_deidad
    (1177, 22), -- Kylian Mbappé: es_brujo_o_bruja
    (1, 23), -- Sasuke Uchiha: es_persona_real
    (12, 23), -- Sasuke Uchiha: es_femenino
    (5, 23), -- Sasuke Uchiha: es_animal
    (9, 23), -- Sasuke Uchiha: es_robot
    (10, 23), -- Sasuke Uchiha: es_alienigena
    (7, 23), -- Sasuke Uchiha: es_deidad
    (1177, 23), -- Sasuke Uchiha: es_brujo_o_bruja
    (2, 24), -- Albert Einstein: es_personaje_ficticio
    (12, 24), -- Albert Einstein: es_femenino
    (5, 24), -- Albert Einstein: es_animal
    (9, 24), -- Albert Einstein: es_robot
    (10, 24), -- Albert Einstein: es_alienigena
    (7, 24), -- Albert Einstein: es_deidad
    (1177, 24), -- Albert Einstein: es_brujo_o_bruja
    (1, 25), -- Hermione Granger: es_persona_real
    (11, 25), -- Hermione Granger: es_masculino
    (13, 25), -- Hermione Granger: es_adulto
    (5, 25), -- Hermione Granger: es_animal
    (9, 25), -- Hermione Granger: es_robot
    (10, 25), -- Hermione Granger: es_alienigena
    (7, 25), -- Hermione Granger: es_deidad
    (1, 26), -- Joker: es_persona_real
    (12, 26), -- Joker: es_femenino
    (5, 26), -- Joker: es_animal
    (9, 26), -- Joker: es_robot
    (10, 26), -- Joker: es_alienigena
    (7, 26), -- Joker: es_deidad
    (1177, 26), -- Joker: es_brujo_o_bruja
    (2, 27), -- Neymar: es_personaje_ficticio
    (12, 27), -- Neymar: es_femenino
    (5, 27), -- Neymar: es_animal
    (9, 27), -- Neymar: es_robot
    (10, 27), -- Neymar: es_alienigena
    (7, 27), -- Neymar: es_deidad
    (1177, 27), -- Neymar: es_brujo_o_bruja
    (1, 28), -- Sonic (Sonic the Hedgehog): es_persona_real
    (12, 28), -- Sonic (Sonic the Hedgehog): es_femenino
    (4, 28), -- Sonic (Sonic the Hedgehog): es_humano
    (9, 28), -- Sonic (Sonic the Hedgehog): es_robot
    (10, 28), -- Sonic (Sonic the Hedgehog): es_alienigena
    (7, 28), -- Sonic (Sonic the Hedgehog): es_deidad
    (1177, 28), -- Sonic (Sonic the Hedgehog): es_brujo_o_bruja
    (1, 29), -- Bart Simpson: es_persona_real
    (12, 29), -- Bart Simpson: es_femenino
    (13, 29), -- Bart Simpson: es_adulto
    (5, 29), -- Bart Simpson: es_animal
    (9, 29), -- Bart Simpson: es_robot
    (10, 29), -- Bart Simpson: es_alienigena
    (7, 29), -- Bart Simpson: es_deidad
    (1, 30), -- Bob Esponja: es_persona_real
    (12, 30), -- Bob Esponja: es_femenino
    (4, 30), -- Bob Esponja: es_humano
    (9, 30), -- Bob Esponja: es_robot
    (10, 30), -- Bob Esponja: es_alienigena
    (7, 30), -- Bob Esponja: es_deidad
    (1177, 30), -- Bob Esponja: es_brujo_o_bruja
    (2, 31), -- Elvis Presley: es_personaje_ficticio
    (12, 31), -- Elvis Presley: es_femenino
    (5, 31), -- Elvis Presley: es_animal
    (9, 31), -- Elvis Presley: es_robot
    (10, 31), -- Elvis Presley: es_alienigena
    (7, 31), -- Elvis Presley: es_deidad
    (1177, 31), -- Elvis Presley: es_brujo_o_bruja
    (1, 32), -- Itachi Uchiha: es_persona_real
    (12, 32), -- Itachi Uchiha: es_femenino
    (5, 32), -- Itachi Uchiha: es_animal
    (9, 32), -- Itachi Uchiha: es_robot
    (10, 32), -- Itachi Uchiha: es_alienigena
    (7, 32), -- Itachi Uchiha: es_deidad
    (1177, 32), -- Itachi Uchiha: es_brujo_o_bruja
    (1, 33), -- Kakashi Hatake: es_persona_real
    (12, 33), -- Kakashi Hatake: es_femenino
    (5, 33), -- Kakashi Hatake: es_animal
    (9, 33), -- Kakashi Hatake: es_robot
    (10, 33), -- Kakashi Hatake: es_alienigena
    (7, 33), -- Kakashi Hatake: es_deidad
    (1177, 33), -- Kakashi Hatake: es_brujo_o_bruja
    (2, 34), -- LeBron James: es_personaje_ficticio
    (12, 34), -- LeBron James: es_femenino
    (5, 34), -- LeBron James: es_animal
    (9, 34), -- LeBron James: es_robot
    (10, 34), -- LeBron James: es_alienigena
    (7, 34), -- LeBron James: es_deidad
    (1177, 34), -- LeBron James: es_brujo_o_bruja
    (1, 35), -- Light Yagami: es_persona_real
    (12, 35), -- Light Yagami: es_femenino
    (5, 35), -- Light Yagami: es_animal
    (9, 35), -- Light Yagami: es_robot
    (10, 35), -- Light Yagami: es_alienigena
    (7, 35), -- Light Yagami: es_deidad
    (1177, 35), -- Light Yagami: es_brujo_o_bruja
    (1, 36), -- Link (The Legend of Zelda): es_persona_real
    (12, 36), -- Link (The Legend of Zelda): es_femenino
    (5, 36), -- Link (The Legend of Zelda): es_animal
    (9, 36), -- Link (The Legend of Zelda): es_robot
    (10, 36), -- Link (The Legend of Zelda): es_alienigena
    (7, 36), -- Link (The Legend of Zelda): es_deidad
    (1177, 36), -- Link (The Legend of Zelda): es_brujo_o_bruja
    (1, 37), -- Luigi (Super Mario): es_persona_real
    (12, 37), -- Luigi (Super Mario): es_femenino
    (14, 37), -- Luigi (Super Mario): es_menor
    (5, 37), -- Luigi (Super Mario): es_animal
    (9, 37), -- Luigi (Super Mario): es_robot
    (10, 37), -- Luigi (Super Mario): es_alienigena
    (7, 37), -- Luigi (Super Mario): es_deidad
    (1, 38), -- Luke Skywalker: es_persona_real
    (12, 38), -- Luke Skywalker: es_femenino
    (5, 38), -- Luke Skywalker: es_animal
    (9, 38), -- Luke Skywalker: es_robot
    (10, 38), -- Luke Skywalker: es_alienigena
    (7, 38), -- Luke Skywalker: es_deidad
    (1177, 38), -- Luke Skywalker: es_brujo_o_bruja
    (1, 39), -- Roronoa Zoro: es_persona_real
    (12, 39), -- Roronoa Zoro: es_femenino
    (5, 39), -- Roronoa Zoro: es_animal
    (9, 39), -- Roronoa Zoro: es_robot
    (10, 39), -- Roronoa Zoro: es_alienigena
    (7, 39), -- Roronoa Zoro: es_deidad
    (1177, 39), -- Roronoa Zoro: es_brujo_o_bruja
    (1, 40), -- Satoru Gojo: es_persona_real
    (12, 40), -- Satoru Gojo: es_femenino
    (5, 40), -- Satoru Gojo: es_animal
    (9, 40), -- Satoru Gojo: es_robot
    (10, 40), -- Satoru Gojo: es_alienigena
    (7, 40), -- Satoru Gojo: es_deidad
    (1177, 40), -- Satoru Gojo: es_brujo_o_bruja
    (1, 41), -- Sherlock Holmes: es_persona_real
    (12, 41), -- Sherlock Holmes: es_femenino
    (5, 41), -- Sherlock Holmes: es_animal
    (9, 41), -- Sherlock Holmes: es_robot
    (10, 41), -- Sherlock Holmes: es_alienigena
    (7, 41), -- Sherlock Holmes: es_deidad
    (1177, 41), -- Sherlock Holmes: es_brujo_o_bruja
    (1, 42), -- Shrek: es_persona_real
    (12, 42), -- Shrek: es_femenino
    (14, 42), -- Shrek: es_menor
    (4, 42), -- Shrek: es_humano
    (5, 42), -- Shrek: es_animal
    (9, 42), -- Shrek: es_robot
    (10, 42), -- Shrek: es_alienigena
    (1, 43), -- Bowser (Super Mario): es_persona_real
    (12, 43), -- Bowser (Super Mario): es_femenino
    (4, 43), -- Bowser (Super Mario): es_humano
    (9, 43), -- Bowser (Super Mario): es_robot
    (10, 43), -- Bowser (Super Mario): es_alienigena
    (7, 43), -- Bowser (Super Mario): es_deidad
    (1177, 43), -- Bowser (Super Mario): es_brujo_o_bruja
    (1, 44), -- Bugs Bunny: es_persona_real
    (12, 44), -- Bugs Bunny: es_femenino
    (4, 44), -- Bugs Bunny: es_humano
    (9, 44), -- Bugs Bunny: es_robot
    (10, 44), -- Bugs Bunny: es_alienigena
    (7, 44), -- Bugs Bunny: es_deidad
    (1177, 44), -- Bugs Bunny: es_brujo_o_bruja
    (1, 45), -- Capitán América: es_persona_real
    (12, 45), -- Capitán América: es_femenino
    (5, 45), -- Capitán América: es_animal
    (9, 45), -- Capitán América: es_robot
    (10, 45), -- Capitán América: es_alienigena
    (7, 45), -- Capitán América: es_deidad
    (1177, 45), -- Capitán América: es_brujo_o_bruja
    (2, 46), -- Donald Trump: es_personaje_ficticio
    (12, 46), -- Donald Trump: es_femenino
    (5, 46), -- Donald Trump: es_animal
    (9, 46), -- Donald Trump: es_robot
    (10, 46), -- Donald Trump: es_alienigena
    (7, 46), -- Donald Trump: es_deidad
    (1177, 46), -- Donald Trump: es_brujo_o_bruja
    (1, 47), -- Doraemon: es_persona_real
    (12, 47), -- Doraemon: es_femenino
    (4, 47), -- Doraemon: es_humano
    (5, 47), -- Doraemon: es_animal
    (10, 47), -- Doraemon: es_alienigena
    (7, 47), -- Doraemon: es_deidad
    (1177, 47), -- Doraemon: es_brujo_o_bruja
    (1, 48), -- Eren Jaeger: es_persona_real
    (12, 48), -- Eren Jaeger: es_femenino
    (5, 48), -- Eren Jaeger: es_animal
    (9, 48), -- Eren Jaeger: es_robot
    (10, 48), -- Eren Jaeger: es_alienigena
    (7, 48), -- Eren Jaeger: es_deidad
    (1177, 48), -- Eren Jaeger: es_brujo_o_bruja
    (1, 49), -- Freezer (Dragon Ball): es_persona_real
    (12, 49), -- Freezer (Dragon Ball): es_femenino
    (14, 49), -- Freezer (Dragon Ball): es_menor
    (4, 49), -- Freezer (Dragon Ball): es_humano
    (5, 49), -- Freezer (Dragon Ball): es_animal
    (9, 49), -- Freezer (Dragon Ball): es_robot
    (7, 49), -- Freezer (Dragon Ball): es_deidad
    (1, 50), -- Hulk: es_persona_real
    (12, 50), -- Hulk: es_femenino
    (5, 50), -- Hulk: es_animal
    (9, 50), -- Hulk: es_robot
    (10, 50), -- Hulk: es_alienigena
    (7, 50), -- Hulk: es_deidad
    (1177, 50) -- Hulk: es_brujo_o_bruja;

DO $$
BEGIN
    IF EXISTS (
        SELECT 1
        FROM lote_relaciones_negativas propuesta
        JOIN entidad_atributo existente
          ON existente.atributo_id = propuesta.atributo_id
         AND existente.entidad_id = propuesta.entidad_id
        WHERE existente.valor IS TRUE
    ) THEN
        RAISE EXCEPTION
            'El lote negativo contiene relaciones que ya existen como TRUE. No se aplicó ningún cambio.';
    END IF;

    IF EXISTS (
        SELECT 1
        FROM lote_relaciones_negativas propuesta
        LEFT JOIN atributos a ON a.id = propuesta.atributo_id
        LEFT JOIN entidades e ON e.id = propuesta.entidad_id
        WHERE a.id IS NULL OR e.id IS NULL
    ) THEN
        RAISE EXCEPTION
            'El lote negativo contiene atributos o entidades inexistentes.';
    END IF;
END
$$;

INSERT INTO entidad_atributo (atributo_id, entidad_id, valor)
SELECT atributo_id, entidad_id, FALSE
FROM lote_relaciones_negativas
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_esperadas INT;
    relaciones_aplicadas INT;
BEGIN
    SELECT COUNT(*) INTO relaciones_esperadas
    FROM lote_relaciones_negativas;

    SELECT COUNT(*) INTO relaciones_aplicadas
    FROM lote_relaciones_negativas propuesta
    JOIN entidad_atributo existente
      ON existente.atributo_id = propuesta.atributo_id
     AND existente.entidad_id = propuesta.entidad_id
    WHERE existente.valor IS FALSE;

    IF relaciones_aplicadas <> relaciones_esperadas THEN
        RAISE EXCEPTION
            'Verificación fallida: se esperaban % negativas y se encontraron %.',
            relaciones_esperadas, relaciones_aplicadas;
    END IF;
END
$$;

COMMIT;
