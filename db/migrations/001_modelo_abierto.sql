-- ============================================================
-- 001_modelo_abierto.sql
-- Migración del esquema existente al modelo abierto de conocimiento.
-- Compatible con PostgreSQL 17. Es segura para volver a ejecutarse.
-- ============================================================

BEGIN;

-- Los metadatos manuales de clasificación y popularidad dejan de formar
-- parte de la entidad. No se usa CASCADE para detectar dependencias ocultas.
ALTER TABLE entidades
    DROP COLUMN IF EXISTS categoria,
    DROP COLUMN IF EXISTS popularidad;

-- Por defecto, una ausencia de relación debe significar DESCONOCIDO.
-- Los atributos que hayan sido verificados exhaustivamente podrán marcarse
-- posteriormente como cerrados (cerrado = TRUE).
ALTER TABLE atributos
    ADD COLUMN IF NOT EXISTS cerrado BOOLEAN;

UPDATE atributos
SET cerrado = FALSE
WHERE cerrado IS NULL;

ALTER TABLE atributos
    ALTER COLUMN cerrado SET DEFAULT FALSE,
    ALTER COLUMN cerrado SET NOT NULL;

-- Las relaciones preexistentes fueron cargadas como asociaciones positivas.
-- Se preservan convirtiéndolas en valor = TRUE.
ALTER TABLE entidad_atributo
    ADD COLUMN IF NOT EXISTS valor BOOLEAN;

UPDATE entidad_atributo
SET valor = TRUE
WHERE valor IS NULL;

ALTER TABLE entidad_atributo
    ALTER COLUMN valor SET DEFAULT TRUE,
    ALTER COLUMN valor SET NOT NULL;

COMMENT ON COLUMN atributos.cerrado IS
    'TRUE: una relación ausente equivale a NO; FALSE: una relación ausente es DESCONOCIDA.';

COMMENT ON COLUMN entidad_atributo.valor IS
    'Valor explícito de la relación: TRUE significa SÍ y FALSE significa NO.';

COMMIT;
