-- ============================================================
-- 002_eliminar_cerrado.sql
-- Unifica todos los atributos bajo el modelo abierto.
-- ============================================================

BEGIN;

ALTER TABLE atributos
    DROP COLUMN IF EXISTS cerrado;

COMMIT;
