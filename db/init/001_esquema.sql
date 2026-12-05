-- ============================================================
-- 001_esquema.sql - Esquema de Akinoailu
-- ============================================================
-- Esquema independiente para una base de datos nueva.
--
-- MODELO CERRADO:
--   - Una fila en entidad_atributo con valor = TRUE significa SÍ.
--   - La ausencia de una fila significa NO.
--   - No se almacenan relaciones negativas ni desconocidas.
--
-- Orden de ejecución:
--   1. Ejecutar este archivo.
--   2. Ejecutar 002_seed_prueba.sql (si se quieren datos de prueba).
-- ============================================================

-- ------------------------------------------------------------
-- DOMINIOS: modalidades de juego.
-- ------------------------------------------------------------
CREATE TABLE dominios (
    id      SMALLINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre  TEXT NOT NULL UNIQUE
);

-- ------------------------------------------------------------
-- ENTIDADES: personajes, películas, etc.
-- ------------------------------------------------------------
CREATE TABLE entidades (
    id           INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    dominio_id   SMALLINT NOT NULL REFERENCES dominios(id),
    nombre       TEXT NOT NULL,
    fuente_id    TEXT,
    popularidad  INT NOT NULL DEFAULT 0,
    UNIQUE (dominio_id, fuente_id)
);

CREATE UNIQUE INDEX uq_entidades_nombre
    ON entidades (dominio_id, lower(nombre));

-- ------------------------------------------------------------
-- ATRIBUTOS: preguntas de sí/no de cada dominio.
-- ------------------------------------------------------------
CREATE TABLE atributos (
    id          INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    dominio_id  SMALLINT NOT NULL REFERENCES dominios(id),
    nombre      TEXT NOT NULL,
    cerrado     BOOLEAN NOT NULL DEFAULT TRUE,
    UNIQUE (dominio_id, nombre)
);

-- ------------------------------------------------------------
-- ENTIDAD_ATRIBUTO: hechos positivos.
-- Una fila TRUE significa que la entidad tiene el atributo.
-- Si no existe fila, el atributo se considera falso (NO).
-- ------------------------------------------------------------
CREATE TABLE entidad_atributo (
    atributo_id  INT NOT NULL REFERENCES atributos(id) ON DELETE CASCADE,
    entidad_id   INT NOT NULL REFERENCES entidades(id) ON DELETE CASCADE,
    valor        BOOLEAN NOT NULL DEFAULT TRUE CHECK (valor = TRUE),
    PRIMARY KEY (atributo_id, entidad_id)
);

CREATE INDEX idx_ea_entidad
    ON entidad_atributo (entidad_id, atributo_id);
