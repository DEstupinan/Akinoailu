-- ============================================================
-- 010_relaciones_negativas.sql
-- Primer lote de relaciones negativas explícitas del catálogo.
--
-- Cobertura: entidades 1 a 50 de la secuencia original del catálogo.
--
-- Criterios:
-- - Las parejas REAL/FICTICIO y MASCULINO/FEMENINO se completan en
--   011_clasificaciones_generales.sql; no se duplican aquí.
-- - No se infiere que un personaje sea ADULTO o MENOR por negar el otro
--   estado: su representación puede variar a lo largo de su historia.
-- - Las demás negativas se registran únicamente cuando el hecho concreto
--   está suficientemente establecido para ese personaje.
--
-- No existe una cuota de negativas por personaje. La ausencia de relación
-- sigue significando DESCONOCIDO y nunca se convierte automáticamente en NO.
-- ============================================================

BEGIN;

CREATE TEMP TABLE lote_relaciones_negativas (
    atributo_id INT NOT NULL,
    entidad_id  INT NOT NULL,
    PRIMARY KEY (atributo_id, entidad_id)
) ON COMMIT DROP;

INSERT INTO lote_relaciones_negativas (atributo_id, entidad_id)
VALUES
    (5, 1), -- Cristiano Ronaldo: es_animal
    (9, 1), -- Cristiano Ronaldo: es_robot
    (10, 1), -- Cristiano Ronaldo: es_alienigena
    (7, 1), -- Cristiano Ronaldo: es_deidad
    (1177, 1), -- Cristiano Ronaldo: es_brujo_o_bruja
    (4, 2), -- Goku (Dragon Ball): es_humano
    (5, 2), -- Goku (Dragon Ball): es_animal
    (9, 2), -- Goku (Dragon Ball): es_robot
    (7, 2), -- Goku (Dragon Ball): es_deidad
    (1177, 2), -- Goku (Dragon Ball): es_brujo_o_bruja
    (5, 3), -- Lionel Messi: es_animal
    (9, 3), -- Lionel Messi: es_robot
    (10, 3), -- Lionel Messi: es_alienigena
    (7, 3), -- Lionel Messi: es_deidad
    (1177, 3), -- Lionel Messi: es_brujo_o_bruja
    (5, 4), -- Mario (Super Mario): es_animal
    (9, 4), -- Mario (Super Mario): es_robot
    (10, 4), -- Mario (Super Mario): es_alienigena
    (7, 4), -- Mario (Super Mario): es_deidad
    (4, 5), -- Pikachu (Pokémon): es_humano
    (9, 5), -- Pikachu (Pokémon): es_robot
    (10, 5), -- Pikachu (Pokémon): es_alienigena
    (7, 5), -- Pikachu (Pokémon): es_deidad
    (1177, 5), -- Pikachu (Pokémon): es_brujo_o_bruja
    (5, 6), -- Harry Potter: es_animal
    (9, 6), -- Harry Potter: es_robot
    (10, 6), -- Harry Potter: es_alienigena
    (7, 6), -- Harry Potter: es_deidad
    (5, 7), -- Naruto Uzumaki: es_animal
    (9, 7), -- Naruto Uzumaki: es_robot
    (10, 7), -- Naruto Uzumaki: es_alienigena
    (7, 7), -- Naruto Uzumaki: es_deidad
    (1177, 7), -- Naruto Uzumaki: es_brujo_o_bruja
    (5, 8), -- Michael Jackson: es_animal
    (9, 8), -- Michael Jackson: es_robot
    (10, 8), -- Michael Jackson: es_alienigena
    (7, 8), -- Michael Jackson: es_deidad
    (1177, 8), -- Michael Jackson: es_brujo_o_bruja
    (4, 9), -- Mickey Mouse: es_humano
    (9, 9), -- Mickey Mouse: es_robot
    (10, 9), -- Mickey Mouse: es_alienigena
    (7, 9), -- Mickey Mouse: es_deidad
    (1177, 9), -- Mickey Mouse: es_brujo_o_bruja
    (5, 10), -- Monkey D. Luffy: es_animal
    (9, 10), -- Monkey D. Luffy: es_robot
    (10, 10), -- Monkey D. Luffy: es_alienigena
    (7, 10), -- Monkey D. Luffy: es_deidad
    (1177, 10), -- Monkey D. Luffy: es_brujo_o_bruja
    (5, 11), -- Spider-Man: es_animal
    (9, 11), -- Spider-Man: es_robot
    (10, 11), -- Spider-Man: es_alienigena
    (7, 11), -- Spider-Man: es_deidad
    (1177, 11), -- Spider-Man: es_brujo_o_bruja
    (5, 12), -- Batman: es_animal
    (9, 12), -- Batman: es_robot
    (10, 12), -- Batman: es_alienigena
    (7, 12), -- Batman: es_deidad
    (1177, 12), -- Batman: es_brujo_o_bruja
    (5, 13), -- Darth Vader: es_animal
    (9, 13), -- Darth Vader: es_robot
    (10, 13), -- Darth Vader: es_alienigena
    (7, 13), -- Darth Vader: es_deidad
    (1177, 13), -- Darth Vader: es_brujo_o_bruja
    (5, 14), -- Diego Maradona: es_animal
    (9, 14), -- Diego Maradona: es_robot
    (10, 14), -- Diego Maradona: es_alienigena
    (7, 14), -- Diego Maradona: es_deidad
    (1177, 14), -- Diego Maradona: es_brujo_o_bruja
    (5, 15), -- Homer Simpson: es_animal
    (9, 15), -- Homer Simpson: es_robot
    (10, 15), -- Homer Simpson: es_alienigena
    (7, 15), -- Homer Simpson: es_deidad
    (5, 16), -- Michael Jordan: es_animal
    (9, 16), -- Michael Jordan: es_robot
    (10, 16), -- Michael Jordan: es_alienigena
    (7, 16), -- Michael Jordan: es_deidad
    (1177, 16), -- Michael Jordan: es_brujo_o_bruja
    (5, 17), -- Pelé: es_animal
    (9, 17), -- Pelé: es_robot
    (10, 17), -- Pelé: es_alienigena
    (7, 17), -- Pelé: es_deidad
    (1177, 17), -- Pelé: es_brujo_o_bruja
    (4, 18), -- Superman: es_humano
    (5, 18), -- Superman: es_animal
    (9, 18), -- Superman: es_robot
    (7, 18), -- Superman: es_deidad
    (1177, 18), -- Superman: es_brujo_o_bruja
    (5, 19), -- Taylor Swift: es_animal
    (9, 19), -- Taylor Swift: es_robot
    (10, 19), -- Taylor Swift: es_alienigena
    (7, 19), -- Taylor Swift: es_deidad
    (1177, 19), -- Taylor Swift: es_brujo_o_bruja
    (4, 20), -- Vegeta (Dragon Ball): es_humano
    (5, 20), -- Vegeta (Dragon Ball): es_animal
    (9, 20), -- Vegeta (Dragon Ball): es_robot
    (7, 20), -- Vegeta (Dragon Ball): es_deidad
    (1177, 20), -- Vegeta (Dragon Ball): es_brujo_o_bruja
    (5, 21), -- Iron Man: es_animal
    (9, 21), -- Iron Man: es_robot
    (10, 21), -- Iron Man: es_alienigena
    (7, 21), -- Iron Man: es_deidad
    (1177, 21), -- Iron Man: es_brujo_o_bruja
    (5, 22), -- Kylian Mbappé: es_animal
    (9, 22), -- Kylian Mbappé: es_robot
    (10, 22), -- Kylian Mbappé: es_alienigena
    (7, 22), -- Kylian Mbappé: es_deidad
    (1177, 22), -- Kylian Mbappé: es_brujo_o_bruja
    (5, 23), -- Sasuke Uchiha: es_animal
    (9, 23), -- Sasuke Uchiha: es_robot
    (10, 23), -- Sasuke Uchiha: es_alienigena
    (7, 23), -- Sasuke Uchiha: es_deidad
    (1177, 23), -- Sasuke Uchiha: es_brujo_o_bruja
    (5, 24), -- Albert Einstein: es_animal
    (9, 24), -- Albert Einstein: es_robot
    (10, 24), -- Albert Einstein: es_alienigena
    (7, 24), -- Albert Einstein: es_deidad
    (1177, 24), -- Albert Einstein: es_brujo_o_bruja
    (5, 25), -- Hermione Granger: es_animal
    (9, 25), -- Hermione Granger: es_robot
    (10, 25), -- Hermione Granger: es_alienigena
    (7, 25), -- Hermione Granger: es_deidad
    (5, 26), -- Joker: es_animal
    (9, 26), -- Joker: es_robot
    (10, 26), -- Joker: es_alienigena
    (7, 26), -- Joker: es_deidad
    (1177, 26), -- Joker: es_brujo_o_bruja
    (5, 27), -- Neymar: es_animal
    (9, 27), -- Neymar: es_robot
    (10, 27), -- Neymar: es_alienigena
    (7, 27), -- Neymar: es_deidad
    (1177, 27), -- Neymar: es_brujo_o_bruja
    (4, 28), -- Sonic (Sonic the Hedgehog): es_humano
    (9, 28), -- Sonic (Sonic the Hedgehog): es_robot
    (10, 28), -- Sonic (Sonic the Hedgehog): es_alienigena
    (7, 28), -- Sonic (Sonic the Hedgehog): es_deidad
    (1177, 28), -- Sonic (Sonic the Hedgehog): es_brujo_o_bruja
    (5, 29), -- Bart Simpson: es_animal
    (9, 29), -- Bart Simpson: es_robot
    (10, 29), -- Bart Simpson: es_alienigena
    (7, 29), -- Bart Simpson: es_deidad
    (4, 30), -- Bob Esponja: es_humano
    (9, 30), -- Bob Esponja: es_robot
    (10, 30), -- Bob Esponja: es_alienigena
    (7, 30), -- Bob Esponja: es_deidad
    (1177, 30), -- Bob Esponja: es_brujo_o_bruja
    (5, 31), -- Elvis Presley: es_animal
    (9, 31), -- Elvis Presley: es_robot
    (10, 31), -- Elvis Presley: es_alienigena
    (7, 31), -- Elvis Presley: es_deidad
    (1177, 31), -- Elvis Presley: es_brujo_o_bruja
    (5, 32), -- Itachi Uchiha: es_animal
    (9, 32), -- Itachi Uchiha: es_robot
    (10, 32), -- Itachi Uchiha: es_alienigena
    (7, 32), -- Itachi Uchiha: es_deidad
    (1177, 32), -- Itachi Uchiha: es_brujo_o_bruja
    (5, 33), -- Kakashi Hatake: es_animal
    (9, 33), -- Kakashi Hatake: es_robot
    (10, 33), -- Kakashi Hatake: es_alienigena
    (7, 33), -- Kakashi Hatake: es_deidad
    (1177, 33), -- Kakashi Hatake: es_brujo_o_bruja
    (5, 34), -- LeBron James: es_animal
    (9, 34), -- LeBron James: es_robot
    (10, 34), -- LeBron James: es_alienigena
    (7, 34), -- LeBron James: es_deidad
    (1177, 34), -- LeBron James: es_brujo_o_bruja
    (5, 35), -- Light Yagami: es_animal
    (9, 35), -- Light Yagami: es_robot
    (10, 35), -- Light Yagami: es_alienigena
    (7, 35), -- Light Yagami: es_deidad
    (1177, 35), -- Light Yagami: es_brujo_o_bruja
    (5, 36), -- Link (The Legend of Zelda): es_animal
    (9, 36), -- Link (The Legend of Zelda): es_robot
    (10, 36), -- Link (The Legend of Zelda): es_alienigena
    (7, 36), -- Link (The Legend of Zelda): es_deidad
    (1177, 36), -- Link (The Legend of Zelda): es_brujo_o_bruja
    (5, 37), -- Luigi (Super Mario): es_animal
    (9, 37), -- Luigi (Super Mario): es_robot
    (10, 37), -- Luigi (Super Mario): es_alienigena
    (7, 37), -- Luigi (Super Mario): es_deidad
    (5, 38), -- Luke Skywalker: es_animal
    (9, 38), -- Luke Skywalker: es_robot
    (10, 38), -- Luke Skywalker: es_alienigena
    (7, 38), -- Luke Skywalker: es_deidad
    (1177, 38), -- Luke Skywalker: es_brujo_o_bruja
    (5, 39), -- Roronoa Zoro: es_animal
    (9, 39), -- Roronoa Zoro: es_robot
    (10, 39), -- Roronoa Zoro: es_alienigena
    (7, 39), -- Roronoa Zoro: es_deidad
    (1177, 39), -- Roronoa Zoro: es_brujo_o_bruja
    (5, 40), -- Satoru Gojo: es_animal
    (9, 40), -- Satoru Gojo: es_robot
    (10, 40), -- Satoru Gojo: es_alienigena
    (7, 40), -- Satoru Gojo: es_deidad
    (1177, 40), -- Satoru Gojo: es_brujo_o_bruja
    (5, 41), -- Sherlock Holmes: es_animal
    (9, 41), -- Sherlock Holmes: es_robot
    (10, 41), -- Sherlock Holmes: es_alienigena
    (7, 41), -- Sherlock Holmes: es_deidad
    (1177, 41), -- Sherlock Holmes: es_brujo_o_bruja
    (4, 42), -- Shrek: es_humano
    (5, 42), -- Shrek: es_animal
    (9, 42), -- Shrek: es_robot
    (10, 42), -- Shrek: es_alienigena
    (4, 43), -- Bowser (Super Mario): es_humano
    (9, 43), -- Bowser (Super Mario): es_robot
    (10, 43), -- Bowser (Super Mario): es_alienigena
    (7, 43), -- Bowser (Super Mario): es_deidad
    (1177, 43), -- Bowser (Super Mario): es_brujo_o_bruja
    (4, 44), -- Bugs Bunny: es_humano
    (9, 44), -- Bugs Bunny: es_robot
    (10, 44), -- Bugs Bunny: es_alienigena
    (7, 44), -- Bugs Bunny: es_deidad
    (1177, 44), -- Bugs Bunny: es_brujo_o_bruja
    (5, 45), -- Capitán América: es_animal
    (9, 45), -- Capitán América: es_robot
    (10, 45), -- Capitán América: es_alienigena
    (7, 45), -- Capitán América: es_deidad
    (1177, 45), -- Capitán América: es_brujo_o_bruja
    (5, 46), -- Donald Trump: es_animal
    (9, 46), -- Donald Trump: es_robot
    (10, 46), -- Donald Trump: es_alienigena
    (7, 46), -- Donald Trump: es_deidad
    (1177, 46), -- Donald Trump: es_brujo_o_bruja
    (4, 47), -- Doraemon: es_humano
    (5, 47), -- Doraemon: es_animal
    (10, 47), -- Doraemon: es_alienigena
    (7, 47), -- Doraemon: es_deidad
    (1177, 47), -- Doraemon: es_brujo_o_bruja
    (5, 48), -- Eren Jaeger: es_animal
    (9, 48), -- Eren Jaeger: es_robot
    (10, 48), -- Eren Jaeger: es_alienigena
    (7, 48), -- Eren Jaeger: es_deidad
    (1177, 48), -- Eren Jaeger: es_brujo_o_bruja
    (4, 49), -- Freezer (Dragon Ball): es_humano
    (5, 49), -- Freezer (Dragon Ball): es_animal
    (9, 49), -- Freezer (Dragon Ball): es_robot
    (7, 49), -- Freezer (Dragon Ball): es_deidad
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
