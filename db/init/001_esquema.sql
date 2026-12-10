-- Esquema inicial de Akinoailu.
-- Todas las tablas se crean desde cero; no se aplican parches posteriores.

BEGIN;

CREATE TABLE dominios (
    id      SMALLINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre  TEXT NOT NULL CHECK (btrim(nombre) <> '') UNIQUE
);

CREATE TABLE entidades (
    id          INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    dominio_id  SMALLINT NOT NULL REFERENCES dominios(id),
    nombre      TEXT NOT NULL CHECK (btrim(nombre) <> '')
);

CREATE UNIQUE INDEX uq_entidades_nombre
    ON entidades (dominio_id, lower(nombre));

CREATE TABLE grupos_exclusion (
    id          SMALLINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre      TEXT NOT NULL CHECK (btrim(nombre) <> '') UNIQUE,
    descripcion TEXT NOT NULL CHECK (btrim(descripcion) <> '')
);

CREATE TABLE atributos (
    id          INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    dominio_id  SMALLINT NOT NULL REFERENCES dominios(id),
    nombre      TEXT NOT NULL CHECK (btrim(nombre) <> ''),
    pregunta    TEXT NOT NULL CHECK (btrim(pregunta) <> ''),
    grupo_id    SMALLINT REFERENCES grupos_exclusion(id) ON DELETE RESTRICT,
    UNIQUE (dominio_id, nombre)
);

CREATE INDEX idx_atributos_grupo
    ON atributos (grupo_id, id)
    WHERE grupo_id IS NOT NULL;

CREATE TABLE reglas_inferencia (
    atributo_a_id INT NOT NULL REFERENCES atributos(id) ON DELETE CASCADE,
    atributo_b_id INT NOT NULL REFERENCES atributos(id) ON DELETE CASCADE,
    PRIMARY KEY (atributo_a_id, atributo_b_id),
    CHECK (atributo_a_id <> atributo_b_id)
);

CREATE INDEX idx_reglas_inferencia_destino
    ON reglas_inferencia (atributo_b_id, atributo_a_id);

CREATE TABLE entidad_atributo (
    atributo_id  INT NOT NULL REFERENCES atributos(id) ON DELETE CASCADE,
    entidad_id   INT NOT NULL REFERENCES entidades(id) ON DELETE CASCADE,
    PRIMARY KEY (atributo_id, entidad_id)
);

CREATE INDEX idx_ea_entidad
    ON entidad_atributo (entidad_id, atributo_id);

-- Impide que una entidad tenga dos atributos afirmativos del mismo grupo.
-- El bloqueo por entidad evita que dos inserciones concurrentes eludan la regla.
CREATE OR REPLACE FUNCTION validar_exclusion_mutua()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
DECLARE
    grupo_nuevo SMALLINT;
BEGIN
    SELECT grupo_id
      INTO grupo_nuevo
      FROM atributos
     WHERE id = NEW.atributo_id;

    IF grupo_nuevo IS NULL THEN
        RETURN NEW;
    END IF;

    PERFORM pg_advisory_xact_lock(NEW.entidad_id::bigint);

    IF EXISTS (
        SELECT 1
          FROM entidad_atributo ea
          JOIN atributos a ON a.id = ea.atributo_id
         WHERE ea.entidad_id = NEW.entidad_id
           AND a.grupo_id = grupo_nuevo
           AND ea.atributo_id <> NEW.atributo_id
    ) THEN
        RAISE EXCEPTION
            'La entidad % ya tiene una relación afirmativa en el grupo de exclusión %',
            NEW.entidad_id, grupo_nuevo;
    END IF;

    RETURN NEW;
END;
$$;

CREATE TRIGGER trg_validar_exclusion_mutua
BEFORE INSERT OR UPDATE OF atributo_id, entidad_id
ON entidad_atributo
FOR EACH ROW
EXECUTE FUNCTION validar_exclusion_mutua();

COMMIT;
