-- Sincroniza las secuencias tras insertar IDs explícitos.

BEGIN;
SELECT setval(pg_get_serial_sequence('entidades', 'id'), (SELECT COALESCE(MAX(id), 1) FROM entidades), EXISTS (SELECT 1 FROM entidades));
SELECT setval(pg_get_serial_sequence('atributos', 'id'), (SELECT COALESCE(MAX(id), 1) FROM atributos), EXISTS (SELECT 1 FROM atributos));
COMMIT;
