-- ============================================================
-- 019_auditoria_calidad_y_popularidad_77.sql
-- Revisión de perfiles con popularidad 77: clasificación correcta,
-- cobertura de atributos y eliminación de relaciones redundantes.
-- ============================================================

-- Fuentes:
-- Emiliano Zapata nació en México; fue general y dirigente agrario:
-- https://www.gob.mx/defensa/documentos/8-de-agosto-de-1879-natalicio-del-general-emiliano-zapata
-- https://www.gob.mx/segob/articulos/celebracion-del-139-aniversario-del-natalicio-de-emiliano-zapata
-- Gilberto Santa Rosa nació en Puerto Rico y ganó un Grammy:
-- https://gilbertosantarosa.com/biography/
-- https://www.grammy.com/artists/gilberto-santa-rosa/6773/
-- Juan Luis Guerra ha ganado tres Grammy:
-- https://www.grammy.com/artists/juan-luis-guerra/10737/
-- Juanes fue miembro de Ekhymosis y ganó Grammy:
-- https://www.grammy.com/artists/juanes/9195/
-- Rubén Blades nació en Panamá y ganó premios Grammy:
-- https://www.rubenblades.com/biografia/
-- https://www.grammy.com/artists/ruben-blades/904/
-- La familia Addams: perfiles de Morticia y Gomez:
-- https://www.netflix.com/tudum/articles/wednesday-character-cast-guide-season-1
-- Disney identifica al Gato de Cheshire como personaje de Alicia:
-- https://movies.disney.com/alice-in-wonderland-1951
-- Steam, en la descripción oficial del juego de Scott Cawthon, define a
-- Freddy y sus compañeros como robots animatrónicos:
-- https://store.steampowered.com/app/319510/Five_Nights_at_Freddys/
-- Disney identifica a Shere Khan como tigre y a Mowgli como humano:
-- https://movies.disney.com/the-jungle-book-1967
-- Disney describe a Tigger como tigre:
-- https://characters.disney.com/winnie-the-pooh/tigger

BEGIN;

-- Emiliano Zapata no era de origen estadounidense: fue mexicano.
DELETE FROM entidad_atributo
WHERE (atributo_id, entidad_id) IN (
    (109, 3538)
);

-- El país de nacimiento ya determina la región de nacimiento en estos casos.
DELETE FROM entidad_atributo
WHERE (atributo_id, entidad_id) IN (
    (3628, 286), -- Gilberto Santa Rosa: ya consta Puerto Rico
    (3628, 289), -- Héctor Lavoe: ya consta Puerto Rico
    (3628, 308)  -- Rubén Blades: ya consta Panamá
);

-- La clasificación de género musical más específica ya está presente.
DELETE FROM entidad_atributo
WHERE (atributo_id, entidad_id) IN (
    (3293, 296)  -- Manuel Turizo: ya consta reguetón
);

-- Cobertura y atributos faltantes:
INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    (4, 275),    -- Christopher Robin: humano
    (4, 278),    -- Eddie Munson: humano
    (5, 279),    -- Gato de Cheshire: animal
    (1527, 279), -- Gato de Cheshire: animal antropomórfico
    (9, 272),    -- Bonnie: animatrónico/robot
    (9, 274),    -- Chica: animatrónico/robot
    (9, 281),    -- Foxy: animatrónico/robot
    (9, 282),    -- Freddy Fazbear: animatrónico/robot
    (9, 312),    -- Springtrap: animatrónico/robot
    (5, 272),    -- Bonnie: personaje basado en conejo
    (5, 274),    -- Chica: personaje basado en ave
    (5, 281),    -- Foxy: personaje basado en zorro
    (5, 282),    -- Freddy Fazbear: personaje basado en oso
    (5, 312),    -- Springtrap: personaje basado en conejo
    (1527, 272),-- Bonnie: diseño animal antropomórfico
    (1527, 274),-- Chica: diseño animal antropomórfico
    (1527, 281),-- Foxy: diseño animal antropomórfico
    (1527, 282),-- Freddy Fazbear: diseño animal antropomórfico
    (1527, 312),-- Springtrap: diseño animal antropomórfico
    (6, 283),    -- Freddy Krueger: entidad sobrenatural
    (4, 285),    -- Geppetto: humano
    (3259, 285), -- Geppetto: figura paterna de Pinocho
    (4, 287),    -- Hannibal Lecter: humano
    (4, 288),    -- Homero Addams: humano
    (4, 295),    -- Reina de Corazones: humana
    (4, 298),    -- Megara: humana
    (4, 299),    -- Merlina Addams: humana
    (4, 300),    -- Michael Corleone: humano
    (4, 301),    -- Morticia Addams: humana
    (4, 302),    -- Mowgli: humano
    (4, 303),    -- Norman Bates: humano
    (4, 314),    -- Tío Lucas: humano
    (4, 316),    -- William Afton: humano
    (5, 311),    -- Shere Khan: tigre
    (1527, 311), -- Shere Khan: animal antropomórfico
    (5, 313),    -- Tigger: tigre
    (1527, 313), -- Tigger: animal antropomórfico
    (1527, 318), -- Winnie the Pooh: animal antropomórfico
    (3465, 286), -- Gilberto Santa Rosa: ganador de un Grammy
    (3465, 293), -- Juan Luis Guerra: ganador de un Grammy
    (3465, 294), -- Juanes: ganador de un Grammy
    (3284, 294), -- Juanes: miembro de Ekhymosis
    (3465, 308), -- Rubén Blades: ganador de un Grammy
    (43, 3538),  -- Emiliano Zapata: general / militar
    (39, 3538),  -- Emiliano Zapata: líder revolucionario
    (34, 3538)   -- Emiliano Zapata: reconocido como héroe nacional
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

-- Winnie the Pooh ya estaba clasificado como animal, solo faltaba
-- explicitar su carácter antropomórfico. Tigger ya está clasificado
-- como animal en el catálogo original; se refuerza su rasgo humanoide.

DO $$
DECLARE
    relaciones_faltantes INTEGER;
    relaciones_indebidas INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (4, 275), (4, 278), (5, 279), (1527, 279),
        (9, 272), (9, 274), (9, 281), (9, 282), (9, 312),
        (5, 272), (5, 274), (5, 281), (5, 282), (5, 312),
        (1527, 272), (1527, 274), (1527, 281), (1527, 282), (1527, 312),
        (6, 283), (4, 285), (3259, 285), (4, 287), (4, 288),
        (4, 295), (4, 298), (4, 299), (4, 300), (4, 301),
        (4, 302), (4, 303), (4, 314), (4, 316),
        (5, 311), (1527, 311), (5, 313), (1527, 313), (1527, 318),
        (3465, 286), (3465, 293), (3465, 294), (3284, 294),
        (3465, 308), (43, 3538), (39, 3538), (34, 3538)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1 FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    SELECT COUNT(*)
    INTO relaciones_indebidas
    FROM (VALUES
        (109, 3538),
        (3628, 286),
        (3628, 289),
        (3628, 308),
        (3293, 296)
    ) AS retiradas(atributo_id, entidad_id)
    WHERE EXISTS (
        SELECT 1 FROM entidad_atributo ea
        WHERE ea.atributo_id = retiradas.atributo_id
          AND ea.entidad_id = retiradas.entidad_id
    );

    IF relaciones_faltantes <> 0 OR relaciones_indebidas <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 019 fallida: % relaciones nuevas faltantes y % relaciones retiradas aún presentes',
            relaciones_faltantes, relaciones_indebidas;
    END IF;
END;
$$;

COMMIT;
