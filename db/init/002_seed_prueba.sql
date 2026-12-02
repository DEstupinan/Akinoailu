-- ============================================================
-- 002_seed_prueba.sql - 30 personajes x 20 atributos (pruebas)
-- ============================================================
-- Seed COMPLETO: cada personaje recibe una fila por cada atributo,
-- TRUE si está en su lista de verdaderos y FALSE en caso contrario.
-- Así, para estos 30, no hay "desconocidos": si el usuario responde
-- con sinceridad, el personaje nunca se elimina por error.
-- ============================================================

INSERT INTO dominios (nombre)
VALUES ('personajes');

-- ------------------------------------------------------------
-- Atributos del dominio 'personajes'
-- Significado de los nombres ambiguos:
--   americano           -> nacido en el continente americano
--   africano_o_asiatico -> nacido en África o Asia
--   nacido_antes_de_1900
-- ------------------------------------------------------------
INSERT INTO atributos (dominio_id, nombre)
SELECT d.id, a.nombre
FROM dominios d,
     unnest(ARRAY[
        'hombre', 'vivo',
        'europeo', 'americano', 'africano_o_asiatico', 'hispanohablante',
        'nacido_antes_de_1900',
        'deportista', 'futbolista', 'tenista',
        'cantante', 'compositor', 'actor',
        'escritor', 'cientifico', 'fisico',
        'politico', 'jefe_de_estado',
        'pintor', 'premio_nobel'
     ]) AS a(nombre)
WHERE d.nombre = 'personajes';

-- ------------------------------------------------------------
-- Personajes y SOLO sus atributos verdaderos.
-- (Los falsos se generan solos más abajo, sin riesgo de olvidos.)
-- ------------------------------------------------------------
CREATE TEMP TABLE seed_personajes (
    nombre     TEXT,
    verdaderos TEXT[]
);

INSERT INTO seed_personajes (nombre, verdaderos) VALUES
-- Futbolistas y deportistas (pares casi idénticos a propósito)
('Lionel Messi',            ARRAY['hombre','vivo','americano','hispanohablante','deportista','futbolista']),
('Cristiano Ronaldo',       ARRAY['hombre','vivo','europeo','deportista','futbolista']),
('Diego Maradona',          ARRAY['hombre','americano','hispanohablante','deportista','futbolista']),
('Rafael Nadal',            ARRAY['hombre','vivo','europeo','hispanohablante','deportista','tenista']),
('Serena Williams',         ARRAY['vivo','americano','deportista','tenista']),
('Michael Jordan',          ARRAY['hombre','vivo','americano','deportista']),
-- Música
('Shakira',                 ARRAY['vivo','americano','hispanohablante','cantante','compositor']),
('Beyoncé',                 ARRAY['vivo','americano','cantante','compositor']),
('Michael Jackson',         ARRAY['hombre','americano','cantante','compositor']),
('John Lennon',             ARRAY['hombre','europeo','cantante','compositor']),
('Wolfgang Amadeus Mozart', ARRAY['hombre','europeo','nacido_antes_de_1900','compositor']),
-- Ciencia
('Albert Einstein',         ARRAY['hombre','europeo','nacido_antes_de_1900','cientifico','fisico','premio_nobel']),
('Marie Curie',             ARRAY['europeo','nacido_antes_de_1900','cientifico','fisico','premio_nobel']),
('Isaac Newton',            ARRAY['hombre','europeo','nacido_antes_de_1900','cientifico','fisico']),
('Charles Darwin',          ARRAY['hombre','europeo','nacido_antes_de_1900','cientifico']),
('Stephen Hawking',         ARRAY['hombre','europeo','cientifico','fisico']),
-- Arte y literatura
('Frida Kahlo',             ARRAY['americano','hispanohablante','pintor']),
('Pablo Picasso',           ARRAY['hombre','europeo','hispanohablante','nacido_antes_de_1900','pintor']),
('Leonardo da Vinci',       ARRAY['hombre','europeo','nacido_antes_de_1900','pintor','cientifico']),
('Gabriel García Márquez',  ARRAY['hombre','americano','hispanohablante','escritor','premio_nobel']),
('Miguel de Cervantes',     ARRAY['hombre','europeo','hispanohablante','nacido_antes_de_1900','escritor']),
('J. K. Rowling',           ARRAY['vivo','europeo','escritor']),
-- Política
('Mahatma Gandhi',          ARRAY['hombre','africano_o_asiatico','nacido_antes_de_1900','politico']),
('Nelson Mandela',          ARRAY['hombre','africano_o_asiatico','politico','jefe_de_estado','premio_nobel']),
('Barack Obama',            ARRAY['hombre','vivo','americano','politico','jefe_de_estado','premio_nobel']),
('Fidel Castro',            ARRAY['hombre','americano','hispanohablante','politico','jefe_de_estado']),
('Abraham Lincoln',         ARRAY['hombre','americano','nacido_antes_de_1900','politico','jefe_de_estado']),
('Napoleón Bonaparte',      ARRAY['hombre','europeo','nacido_antes_de_1900','politico','jefe_de_estado']),
-- Cine
('Tom Hanks',               ARRAY['hombre','vivo','americano','actor']),
('Meryl Streep',            ARRAY['vivo','americano','actor']);

-- ------------------------------------------------------------
-- COMPROBACIONES (si fallan, la inicialización se aborta)
-- ------------------------------------------------------------
DO $$
DECLARE
    malos TEXT;
    total INT;
    distintos INT;
BEGIN
    -- 1. Ningún verdadero puede ser un atributo que no existe (typos).
    SELECT string_agg(DISTINCT v, ', ') INTO malos
    FROM seed_personajes s, unnest(s.verdaderos) AS v
    WHERE v NOT IN (SELECT nombre FROM atributos);
    IF malos IS NOT NULL THEN
        RAISE EXCEPTION 'Atributos inexistentes en el seed: %', malos;
    END IF;

    -- 2. No puede haber dos personajes con exactamente los mismos
    --    atributos: serían imposibles de distinguir.
    SELECT count(*), count(DISTINCT (SELECT array_agg(x ORDER BY x)
                                     FROM unnest(verdaderos) AS x))
      INTO total, distintos
    FROM seed_personajes;
    IF total <> distintos THEN
        RAISE EXCEPTION 'Hay personajes indistinguibles en el seed (% de %)',
                        total - distintos, total;
    END IF;
END $$;

-- ------------------------------------------------------------
-- Inserción real
-- ------------------------------------------------------------
INSERT INTO entidades (dominio_id, nombre)
SELECT d.id, s.nombre
FROM seed_personajes s
CROSS JOIN dominios d
WHERE d.nombre = 'personajes';

-- Una fila por (personaje, atributo): TRUE si está en su lista, FALSE si no.
INSERT INTO entidad_atributo (atributo_id, entidad_id, valor)
SELECT a.id, e.id, (a.nombre = ANY (s.verdaderos))
FROM seed_personajes s
JOIN entidades e ON e.nombre = s.nombre
JOIN atributos a ON a.dominio_id = e.dominio_id;

DROP TABLE seed_personajes;
