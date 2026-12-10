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

CREATE TABLE atributos (
    id          INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    dominio_id  SMALLINT NOT NULL REFERENCES dominios(id),
    nombre      TEXT NOT NULL CHECK (btrim(nombre) <> ''),
    pregunta    TEXT NOT NULL CHECK (btrim(pregunta) <> ''),
    UNIQUE (dominio_id, nombre)
);

-- Cada fila representa una implicación positiva: si A es verdadero, B también lo es.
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

COMMIT;
