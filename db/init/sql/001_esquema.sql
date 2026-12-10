-- ============================================================
-- 001_esquema_akinoailu_actualizado.sql
-- Esquema para Akinoailu v3 | PostgreSQL
-- ============================================================

CREATE TABLE dominios (
    id      SMALLINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre  TEXT NOT NULL CHECK (btrim(nombre) <> '') UNIQUE
);

-- popularidad se conserva como dato disponible para usos futuros.
-- fuente_id solo se usa durante la importación y no se almacena.
CREATE TABLE entidades (
    id          INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    dominio_id  SMALLINT NOT NULL REFERENCES dominios(id),
    nombre      TEXT NOT NULL CHECK (btrim(nombre) <> ''),
    categoria   TEXT NOT NULL CHECK (btrim(categoria) <> ''),
    popularidad INTEGER NOT NULL CHECK (popularidad BETWEEN 0 AND 100)
);

-- Índice único funcional: PostgreSQL no permite expresiones dentro
-- de una restricción UNIQUE de tabla.
CREATE UNIQUE INDEX uq_entidades_nombre
    ON entidades (dominio_id, lower(nombre));

-- nombre almacena la clave interna y pregunta conserva el texto mostrado
-- al usuario. La ausencia de una relación representa una respuesta NO.
CREATE TABLE atributos (
    id          INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    dominio_id  SMALLINT NOT NULL REFERENCES dominios(id),
    nombre      TEXT NOT NULL CHECK (btrim(nombre) <> ''),
    pregunta    TEXT NOT NULL CHECK (btrim(pregunta) <> ''),
    UNIQUE (dominio_id, nombre)
);

CREATE TABLE entidad_atributo (
    atributo_id  INT NOT NULL REFERENCES atributos(id) ON DELETE CASCADE,
    entidad_id   INT NOT NULL REFERENCES entidades(id) ON DELETE CASCADE,
    PRIMARY KEY (atributo_id, entidad_id)
);

CREATE INDEX idx_ea_entidad
    ON entidad_atributo (entidad_id, atributo_id);
