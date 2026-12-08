-- ============================================================
-- 013_enriquecimiento_01_personajes_baja_cobertura.sql
-- Primera tanda de enriquecimiento de personajes con baja cobertura.
--
-- Solo se agregan relaciones afirmativas respaldadas por fuentes.
-- No se infieren respuestas negativas ni se modifica el esquema.
-- ============================================================

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    -- Marceline (Hora de aventuras), entidad 1652.
    -- Vampira, música/cantante, ser sobrenatural, adulta y rasgos
    -- de su serie/franquicia.
    (1172, 1652), -- es_vampiro
    (6, 1652),    -- es_ser_sobrenatural
    (57, 1652),   -- es_musico
    (58, 1652),   -- es_cantante
    (30, 1652),   -- es_de_franquicia
    (22, 1652),   -- es_de_serie_tv
    (122, 1652),  -- ambientado_fantasia
    (13, 1652),   -- es_adulto
    (1342, 1652), -- tiene_pelo_negro

    -- Dino (Los Picapiedra), entidad 792.
    (3252, 792),  -- es_mascota_o_companero
    (1484, 792),  -- aparece_en_los_picapiedra
    (30, 792),    -- es_de_franquicia
    (22, 792),    -- es_de_serie_tv
    (21, 792),    -- es_de_animacion
    (125, 792),   -- ambientado_comedia

    -- Vaca (La vaca y el pollito), entidad 1204.
    (14, 1204),   -- es_menor
    (22, 1204),   -- es_de_serie_tv
    (30, 1204),   -- es_de_franquicia
    (21, 1204),   -- es_de_animacion
    (125, 1204),  -- ambientado_comedia
    (3596, 1204), -- es_hermano_menor

    -- Pochita (Chainsaw Man), entidad 641.
    (6, 641),     -- es_ser_sobrenatural
    (5, 641),     -- es_animal (representado como perro)
    (3252, 641),  -- es_mascota_o_companero
    (30, 641),    -- es_de_franquicia
    (26, 641),    -- es_de_libro (manga publicado en volúmenes)

    -- Moby Dick, entidad 2444.
    (32, 2444)    -- es_antagonista
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

COMMIT;
