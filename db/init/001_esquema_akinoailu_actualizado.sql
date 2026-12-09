-- ============================================================
-- 001_esquema_akinoailu_actualizado.sql
-- Esquema para Akinoailu v3 | PostgreSQL
-- ============================================================

CREATE TABLE dominios (
    id      SMALLINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre  TEXT NOT NULL CHECK (btrim(nombre) <> '') UNIQUE
);

-- Las entidades se identifican por dominio y nombre; no se mantienen
-- categorías ni puntuaciones manuales de popularidad.
CREATE TABLE entidades (
    id          INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    dominio_id  SMALLINT NOT NULL REFERENCES dominios(id),
    nombre      TEXT NOT NULL CHECK (btrim(nombre) <> '')
);

-- Índice único funcional: PostgreSQL no permite expresiones dentro
-- de una restricción UNIQUE de tabla.
CREATE UNIQUE INDEX uq_entidades_nombre
    ON entidades (dominio_id, lower(nombre));

-- nombre almacena la clave interna y pregunta conserva el texto mostrado
-- al usuario.
-- cerrado = TRUE: la ausencia de relación se interpreta como NO.
-- cerrado = FALSE: la ausencia de relación se interpreta como DESCONOCIDO.
CREATE TABLE atributos (
    id          INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    dominio_id  SMALLINT NOT NULL REFERENCES dominios(id),
    nombre      TEXT NOT NULL CHECK (btrim(nombre) <> ''),
    pregunta    TEXT NOT NULL CHECK (btrim(pregunta) <> ''),
    cerrado     BOOLEAN NOT NULL DEFAULT FALSE,
    UNIQUE (dominio_id, nombre)
);

-- Cada relación guarda un hecho explícito: TRUE (sí) o FALSE (no).
-- La ausencia de fila se resuelve consultando atributos.cerrado.
CREATE TABLE entidad_atributo (
    atributo_id  INT NOT NULL REFERENCES atributos(id) ON DELETE CASCADE,
    entidad_id   INT NOT NULL REFERENCES entidades(id) ON DELETE CASCADE,
    valor        BOOLEAN NOT NULL DEFAULT TRUE,
    PRIMARY KEY (atributo_id, entidad_id)
);

COMMENT ON COLUMN atributos.cerrado IS
    'TRUE: una relación ausente equivale a NO; FALSE: una relación ausente es DESCONOCIDA.';

COMMENT ON COLUMN entidad_atributo.valor IS
    'Valor explícito de la relación: TRUE significa SÍ y FALSE significa NO.';

CREATE INDEX idx_ea_entidad
    ON entidad_atributo (entidad_id, atributo_id);
