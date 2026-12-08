-- ============================================================
-- 036_auditoria_calidad_y_popularidad_60.sql
-- Auditoría de cobertura para perfiles seleccionados de popularidad 60.
-- ============================================================

-- Fuentes:
-- Artorias es un caballero humano corrompido por el Abismo.
-- https://darksouls.wiki.fextralife.com/Artorias+the+Abysswalker
-- Beast Boy es un adolescente humano con capacidad de transformarse en animales.
-- https://www.dc.com/characters/beast-boy
-- Constantine es humano, adulto, protagonista, mago y ladrón/conman.
-- https://www.dc.com/characters/john-constantine
-- Hornet es una guerrera que protagoniza Hollow Knight: Silksong y combate con aguja.
-- https://store.steampowered.com/app/1030300/Hollow_Knight_Silksong/
-- Shohei Ohtani es adulto y jugador profesional de béisbol.
-- https://www.mlb.com/player/shohei-ohtani-660271
-- Wayne Gretzky es adulto y jugador profesional de hockey.
-- https://www.nhlpa.com/player/9345/wayne-gretzky/

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    -- Artorias: humano adulto; ya constan guerrero, espada y antagonismo.
    (4, 2107),
    (13, 2107),

    -- Beast Boy: humano, adolescente, protagonista y con poderes de transformación.
    (4, 2128),
    (14, 2128),
    (31, 2128),
    (36, 2128),

    -- Constantine: humano, adulto, protagonista y ladrón/conman; ya consta magia.
    (4, 2130),
    (13, 2130),
    (31, 2130),
    (3247, 2130),

    -- Hornet: protagonista y usuaria de su aguja como arma.
    (31, 2155),
    (3451, 2155),

    -- Shohei Ohtani: adulto; ya constan deportista y beisbolista.
    (13, 2223),

    -- Wayne Gretzky: adulto; ya consta como deportista y nacido en Canadá.
    (13, 2238)
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (4, 2107), (13, 2107),
        (4, 2128), (14, 2128), (31, 2128), (36, 2128),
        (4, 2130), (13, 2130), (31, 2130), (3247, 2130),
        (31, 2155), (3451, 2155),
        (13, 2223),
        (13, 2238)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 036 fallida: % relaciones nuevas faltantes',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;
