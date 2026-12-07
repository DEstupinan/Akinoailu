-- ============================================================
-- 001_esquema_akinoailu_actualizado.sql
-- Esquema para Akinoailu v3 | PostgreSQL
-- ============================================================

CREATE TABLE dominios (
    id      SMALLINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre  TEXT NOT NULL UNIQUE
);

-- popularidad se conserva como dato disponible para usos futuros.
-- fuente_id solo se usa durante la importación y no se almacena.
CREATE TABLE entidades (
    id          INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    dominio_id  SMALLINT NOT NULL REFERENCES dominios(id),
    nombre      TEXT NOT NULL,
    categoria   TEXT NOT NULL,
    popularidad INTEGER NOT NULL
);

-- Índice único funcional: PostgreSQL no permite expresiones dentro
-- de una restricción UNIQUE de tabla.
CREATE UNIQUE INDEX uq_entidades_nombre
    ON entidades (dominio_id, lower(nombre));

-- cerrado se omite; nombre almacena atributo_clave y pregunta conserva
-- el texto mostrado al usuario.
CREATE TABLE atributos (
    id          INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    dominio_id  SMALLINT NOT NULL REFERENCES dominios(id),
    nombre      TEXT NOT NULL,
    pregunta    TEXT NOT NULL,
    UNIQUE (dominio_id, nombre)
);

CREATE TABLE entidad_atributo (
    atributo_id  INT NOT NULL REFERENCES atributos(id) ON DELETE CASCADE,
    entidad_id   INT NOT NULL REFERENCES entidades(id) ON DELETE CASCADE,
    valor        BOOLEAN NOT NULL DEFAULT TRUE CHECK (valor = TRUE),
    PRIMARY KEY (atributo_id, entidad_id)
);

CREATE INDEX idx_ea_entidad
    ON entidad_atributo (entidad_id, atributo_id);
