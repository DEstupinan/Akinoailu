-- ============================================================
-- 014_enriquecimiento_popularidad_88_85.sql
-- Auditoría de cobertura para personajes con popularidad 88-85.
--
-- Se agregan únicamente relaciones claras y respaldadas por fuentes.
-- No se crean atributos ni se fuerzan cuotas de relaciones por personaje.
-- ============================================================

-- Bugs Bunny: personaje de Warner Bros. Animation / Looney Tunes.
-- Warner Bros. identifica Looney Tunes como parte de su catálogo oficial.
-- https://www.warnerbros.co.jp/character/

-- David Beckham: cofundador y copropietario de Inter Miami; fundador de
-- Studio 99, productora de documentales, series y formatos audiovisuales.
-- Biografía oficial:
-- https://www.davidbeckham.com/about

-- Justin Bieber: compositor acreditado en canciones propias, y ganador
-- de dos premios Grammy según la Recording Academy.
-- https://www.grammy.com/artists/justin-bieber/10220

-- Lara Croft: el sitio oficial de Tomb Raider la describe explícitamente
-- como arqueóloga y aventurera; el catálogo no tiene atributo arqueóloga,
-- pero sí es_explorador, que corresponde a su actividad de exploración.
-- https://www.tombraider.com/lara-croft

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    (1633, 44),  -- Bugs Bunny: pertenece a una producción de Warner Bros.
    (46, 62),    -- David Beckham: empresario / copropietario de Inter Miami
    (2220, 62),  -- David Beckham: fundador de Studio 99, productora
    (59, 236),   -- Justin Bieber: compositor
    (3465, 236), -- Justin Bieber: ganador de premios Grammy
    (1313, 71)   -- Lara Croft: exploradora
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (1633, 44),
        (46, 62),
        (2220, 62),
        (59, 236),
        (3465, 236),
        (1313, 71)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Faltan % relaciones del enriquecimiento de popularidad 88-85',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;
