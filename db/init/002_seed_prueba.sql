-- ============================================================
-- 002_seed_prueba.sql - Datos de prueba de Akinoailu
-- ============================================================
-- 30 personajes y 20 atributos.
--
-- Este seed está pensado para ejecutarse después de 001_esquema.sql
-- sobre una base de datos nueva.
--
-- MODELO CERRADO:
--   - Se insertan únicamente relaciones verdaderas.
--   - La ausencia de una relación representa NO.
-- ============================================================

BEGIN;

-- ------------------------------------------------------------
-- Dominio
-- ------------------------------------------------------------
INSERT INTO dominios (nombre)
VALUES ('personajes');

-- ------------------------------------------------------------
-- Atributos del dominio personajes
-- ------------------------------------------------------------
INSERT INTO atributos (dominio_id, nombre)
SELECT d.id, a.nombre
FROM dominios d
CROSS JOIN unnest(ARRAY[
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
-- Personajes y sus atributos verdaderos
-- ------------------------------------------------------------
CREATE TEMP TABLE seed_personajes (
    nombre      TEXT PRIMARY KEY,
    verdaderos  TEXT[] NOT NULL
) ON COMMIT DROP;

INSERT INTO seed_personajes (nombre, verdaderos) VALUES
-- Deportes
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
-- Validar que todos los atributos declarados existen.
-- ------------------------------------------------------------
DO $$
DECLARE
    atributos_invalidos TEXT;
    total_personajes INT;
    personajes_distintos INT;
BEGIN
    SELECT string_agg(DISTINCT v, ', ')
    INTO atributos_invalidos
    FROM seed_personajes s
    CROSS JOIN LATERAL unnest(s.verdaderos) AS v
    WHERE NOT EXISTS (
        SELECT 1
        FROM atributos a
        JOIN dominios d ON d.id = a.dominio_id
        WHERE d.nombre = 'personajes'
          AND a.nombre = v
    );

    IF atributos_invalidos IS NOT NULL THEN
        RAISE EXCEPTION 'Atributos inexistentes en el seed: %',
            atributos_invalidos;
    END IF;

    SELECT COUNT(*), COUNT(DISTINCT nombre)
    INTO total_personajes, personajes_distintos
    FROM seed_personajes;

    IF total_personajes <> personajes_distintos THEN
        RAISE EXCEPTION 'Hay nombres de personajes duplicados en el seed';
    END IF;
END $$;

-- ------------------------------------------------------------
-- Insertar entidades
-- ------------------------------------------------------------
INSERT INTO entidades (dominio_id, nombre)
SELECT d.id, s.nombre
FROM seed_personajes s
CROSS JOIN dominios d
WHERE d.nombre = 'personajes';

-- ------------------------------------------------------------
-- Insertar únicamente relaciones positivas.
-- No se insertan filas FALSE.
-- ------------------------------------------------------------
INSERT INTO entidad_atributo (atributo_id, entidad_id, valor)
SELECT a.id, e.id, TRUE
FROM seed_personajes s
JOIN dominios d
  ON d.nombre = 'personajes'
JOIN entidades e
  ON e.dominio_id = d.id
 AND e.nombre = s.nombre
CROSS JOIN LATERAL unnest(s.verdaderos) AS v(nombre)
JOIN atributos a
  ON a.dominio_id = d.id
 AND a.nombre = v.nombre;

-- ------------------------------------------------------------
-- Resumen de los datos insertados
-- ------------------------------------------------------------
DO $$
DECLARE
    total_personajes INT;
    total_atributos INT;
    total_relaciones INT;
BEGIN
    SELECT COUNT(*) INTO total_personajes
    FROM entidades e
    JOIN dominios d ON d.id = e.dominio_id
    WHERE d.nombre = 'personajes';

    SELECT COUNT(*) INTO total_atributos
    FROM atributos a
    JOIN dominios d ON d.id = a.dominio_id
    WHERE d.nombre = 'personajes';

    SELECT COUNT(*) INTO total_relaciones
    FROM entidad_atributo ea
    JOIN entidades e ON e.id = ea.entidad_id
    JOIN dominios d ON d.id = e.dominio_id
    WHERE d.nombre = 'personajes';

    RAISE NOTICE 'Personajes insertados: %', total_personajes;
    RAISE NOTICE 'Atributos insertados: %', total_atributos;
    RAISE NOTICE 'Relaciones positivas insertadas: %', total_relaciones;
END $$;

COMMIT;
