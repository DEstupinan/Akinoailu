-- ============================================================
-- 001_esquema.sql - Esquema inicial de Akinoailu
-- ============================================================
-- Modelo: ENTIDAD <-> ATRIBUTO (relación N:M) agrupado por DOMINIO.
-- Un "dominio" es una modalidad de juego (personajes, películas...).
-- Añadir una modalidad nueva = insertar una fila en `dominios`.
-- Convención: cada tabla tiene `id` (identidad para la máquina) y
-- `nombre` (identidad para las personas). Sin campos duplicados.
-- ============================================================

-- ------------------------------------------------------------
-- DOMINIOS: modalidades de adivinación.
-- ------------------------------------------------------------
CREATE TABLE dominios (
    -- DECISIÓN: SMALLINT porque habrá pocas modalidades.
    id     SMALLINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre TEXT NOT NULL UNIQUE      -- ej. 'personajes'
);

-- ------------------------------------------------------------
-- ENTIDADES: lo que se adivina (personaje, película, comida...).
-- ------------------------------------------------------------
CREATE TABLE entidades (
    -- DECISIÓN: id entero. Las FK de la tabla intermedia (millones de
    -- filas) pesan 4 bytes en vez de un texto, y los JOIN son más rápidos.
    id          INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    dominio_id  SMALLINT NOT NULL REFERENCES dominios(id),
    -- DECISIÓN: el nombre es ÚNICO por dominio (ver índice más abajo).
    -- Los homónimos se desambiguan al importar, estilo Wikipedia:
    -- 'Michael Jordan (baloncestista)'.
    nombre      TEXT NOT NULL,
    -- ID externo (ej. 'Q42' de Wikidata) para reimportar sin duplicar.
    -- Los NULL no chocan entre sí en un UNIQUE, así que las entidades
    -- sin fuente externa (seed, aprendidas jugando) no dan problema.
    fuente_id   TEXT,
    -- Para ordenar/ponderar por fama (ej. nº de sitelinks de Wikidata).
    popularidad INT NOT NULL DEFAULT 0,
    UNIQUE (dominio_id, fuente_id)
);

-- DECISIÓN: unicidad del nombre por dominio, sin distinguir
-- mayúsculas ('Messi' y 'messi' son la misma entidad). Este índice
-- además acelera la búsqueda al aprender ("¿ya existe este personaje?").
CREATE UNIQUE INDEX uq_entidades_nombre ON entidades (dominio_id, lower(nombre));

-- ------------------------------------------------------------
-- ATRIBUTOS: preguntas de sí/no de cada dominio.
-- ------------------------------------------------------------
CREATE TABLE atributos (
    id         INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    -- DECISIÓN: cada atributo pertenece a un dominio. 'vivo' tiene
    -- sentido en personajes pero no en teoremas.
    dominio_id SMALLINT NOT NULL REFERENCES dominios(id),
    nombre     TEXT NOT NULL,        -- lo que ve React: 'hombre', 'vivo'
    UNIQUE (dominio_id, nombre)
);

-- ------------------------------------------------------------
-- ENTIDAD_ATRIBUTO: tabla intermedia con TRES ESTADOS.
--   fila con valor = TRUE   -> sí tiene el atributo
--   fila con valor = FALSE  -> consta que NO lo tiene
--   sin fila                -> DESCONOCIDO (nunca elimina candidatos)
-- ------------------------------------------------------------
CREATE TABLE entidad_atributo (
    atributo_id INT     NOT NULL REFERENCES atributos(id) ON DELETE CASCADE,
    entidad_id  INT     NOT NULL REFERENCES entidades(id) ON DELETE CASCADE,
    valor       BOOLEAN NOT NULL,
    -- DECISIÓN: PK con atributo primero. Sirve para "qué entidades
    -- tienen este atributo" y evita duplicados.
    PRIMARY KEY (atributo_id, entidad_id)
);

-- DECISIÓN: índice inverso. Sirve para "qué atributos tiene esta
-- entidad" y para filtrar por varias respuestas a la vez.
CREATE INDEX idx_ea_entidad ON entidad_atributo (entidad_id, atributo_id);
