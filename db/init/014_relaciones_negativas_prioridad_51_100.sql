-- ============================================================
-- 014_relaciones_negativas_prioridad_51_100.sql
-- Segundo lote de negativas explícitas para personajes prioritarios.
--
-- Cobertura: personajes 51 a 100.
-- Se añaden únicamente distinciones de especie respaldadas por el perfil:
-- - Humanos ya clasificados como tales: no son animales.
-- - Animales conocidos y Piccolo (namekiano): no pertenecen a la especie humana.
--
-- No se completan automáticamente otras categorías. Se dejan DESCONOCIDOS
-- los casos cuya especie, naturaleza o representación puede ser ambigua
-- (por ejemplo Yoda, Gohan, Nezuko, Papá Noel, Gandalf, Pac-Man o Buzz).
-- No se impone un número fijo de negativas por personaje.
--
-- Fuentes oficiales consultadas:
-- - Pato Donald: https://d23.com/a-to-z/donald-duck/
-- - Piccolo: https://en.dragon-ball-official.com/news/01_530.html
-- - Charizard: https://www.pokemon.com/us/pokedex/0006
-- - Donkey Kong: https://csassets.nintendo.com/noaext/image/private/t_KA_PDF/manual-WiiU-Donkey_Kong_Country_Tropical_Freeze?_a=DATAg1AAZAA0#page=7
-- ============================================================

BEGIN;

-- Retira opuestos etarios impuestos por la cuota artificial de la primera
-- tanda. No se puede negar una etapa de vida por afirmar la otra.
DELETE FROM entidad_atributo
WHERE valor IS FALSE
  AND (atributo_id, entidad_id) IN (
      (14, 4),  -- Mario: es_menor
      (13, 6),  -- Harry Potter: es_adulto
      (14, 15), -- Homer Simpson: es_menor
      (13, 25), -- Hermione Granger: es_adulto
      (13, 29), -- Bart Simpson: es_adulto
      (14, 37), -- Luigi: es_menor
      (14, 42), -- Shrek: es_menor
      (14, 49)  -- Freezer: es_menor
  );

CREATE TEMP TABLE lote_relaciones_negativas_prioridad (
    atributo_id INT NOT NULL,
    entidad_id  INT NOT NULL,
    PRIMARY KEY (atributo_id, entidad_id)
) ON COMMIT DROP;

INSERT INTO lote_relaciones_negativas_prioridad (atributo_id, entidad_id)
VALUES
    (5, 51),
    (5, 52),
    (5, 53),
    (5, 54),
    (5, 56),
    (5, 58),
    (5, 59),
    (5, 60),
    (5, 61),
    (5, 62),
    (5, 63),
    (5, 64),
    (5, 65),
    (5, 66),
    (5, 67),
    (5, 70),
    (5, 71),
    (5, 72),
    (5, 73),
    (5, 74),
    (5, 75),
    (5, 76),
    (5, 82),
    (5, 83),
    (5, 84),
    (5, 85),
    (5, 86),
    (5, 87),
    (5, 88),
    (5, 89),
    (5, 90),
    (5, 91),
    (5, 92),
    (5, 93),
    (5, 97),
    (5, 98),
    (5, 99),
    (5, 100),
    (4, 80), -- Pato Donald: pato antropomórfico (D23).
    (4, 81), -- Piccolo: namekiano (Dragon Ball Official Site).
    (4, 95), -- Charizard: Pokémon de tipo Fuego/Volador (Pokédex oficial).
    (4, 96), -- Donkey Kong: gorila (manual oficial de Nintendo).
    (5, 81); -- Piccolo: ser namekiano, no animal.

DO $$
BEGIN
    IF EXISTS (
        SELECT 1
        FROM lote_relaciones_negativas_prioridad propuesta
        JOIN entidad_atributo existente
          ON existente.atributo_id = propuesta.atributo_id
         AND existente.entidad_id = propuesta.entidad_id
        WHERE existente.valor IS TRUE
    ) THEN
        RAISE EXCEPTION
            'La tanda negativa contradice una relación TRUE existente. No se aplicó ningún cambio.';
    END IF;

    IF EXISTS (
        SELECT 1
        FROM lote_relaciones_negativas_prioridad propuesta
        LEFT JOIN atributos a ON a.id = propuesta.atributo_id
        LEFT JOIN entidades e ON e.id = propuesta.entidad_id
        WHERE a.id IS NULL OR e.id IS NULL
    ) THEN
        RAISE EXCEPTION
            'La tanda negativa contiene atributos o entidades inexistentes.';
    END IF;
END
$$;

INSERT INTO entidad_atributo (atributo_id, entidad_id, valor)
SELECT atributo_id, entidad_id, FALSE
FROM lote_relaciones_negativas_prioridad
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_esperadas INT;
    relaciones_false INT;
BEGIN
    SELECT COUNT(*) INTO relaciones_esperadas
    FROM lote_relaciones_negativas_prioridad;

    SELECT COUNT(*) INTO relaciones_false
    FROM lote_relaciones_negativas_prioridad propuesta
    JOIN entidad_atributo existente
      ON existente.atributo_id = propuesta.atributo_id
     AND existente.entidad_id = propuesta.entidad_id
    WHERE existente.valor IS FALSE;

    IF relaciones_false <> relaciones_esperadas THEN
        RAISE EXCEPTION
            'Verificación fallida: se esperaban % negativas y se encontraron %.',
            relaciones_esperadas, relaciones_false;
    END IF;
END
$$;

COMMIT;
