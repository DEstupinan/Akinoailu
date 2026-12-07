\set ON_ERROR_STOP on
-- Punto de entrada: ejecutar con psql -f.
-- Las rutas \ir se resuelven relativas a este archivo.
BEGIN;

\ir 01_entidades.sql
\ir 02_atributos.sql
\ir relaciones/01_identidad_y_clasificacion.sql
\ir relaciones/02_profesiones_y_actividades.sql
\ir relaciones/03_obras_y_franquicias.sql
\ir relaciones/04_origen_y_cronologia.sql
\ir relaciones/05_apariencia_y_rasgos.sql
\ir relaciones/06_habilidades_y_equipo.sql
\ir relaciones/07_vinculos_y_narrativa.sql
\ir relaciones/08_otros.sql

SELECT setval(pg_get_serial_sequence('entidades', 'id'), (SELECT COALESCE(MAX(id), 1) FROM entidades), (SELECT COUNT(*) > 0 FROM entidades));
SELECT setval(pg_get_serial_sequence('atributos', 'id'), (SELECT COALESCE(MAX(id), 1) FROM atributos), (SELECT COUNT(*) > 0 FROM atributos));

COMMIT;
