-- ============================================================
-- 045_auditoria_calidad_y_popularidad_51.sql
-- Auditoría de cobertura para perfiles seleccionados de popularidad 51.
-- ============================================================

-- Fuentes:
-- Satanás es una figura sobrenatural antagonista de las tradiciones abrahámicas.
-- https://www.britannica.com/topic/Satan
-- Mahoma y Buda son figuras adultas de sus respectivas tradiciones religiosas.
-- https://www.britannica.com/biography/Muhammad
-- https://www.britannica.com/biography/Buddha-founder-of-Buddhism
-- Kelly Kelly fue luchadora profesional de WWE.
-- https://www.wwe.com/superstars/kellykelly
-- Oscar Pistorius fue atleta sudafricano.
-- https://www.paralympic.org/oscar-pistorius
-- Xabi Alonso, Raúl González y Steve Nash han ejercido como entrenadores.
-- https://www.realmadrid.com/es-ES/futbol/primer-equipo-masculino/plantilla/xabi-alonso/
-- https://www.realmadrid.com/es-ES/noticias/club/comunicados/comunicado-oficial-raul-27-05-2025
-- https://nbacoaches.com/steve-nash/

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    -- Satanás: antagonista; ya consta como villano sobrenatural.
    (32, 3462),

    -- Mahoma: adulto; ya consta como figura histórica, religiosa y líder.
    (13, 3412),

    -- Buda: adulto; ya consta como figura histórica, religiosa y líder.
    (13, 3342),

    -- Kelly Kelly: adulta; ya consta como luchadora profesional.
    (13, 3399),

    -- Oscar Pistorius: adulto; ya consta como atleta y deportista.
    (13, 3432),

    -- Xabi Alonso: adulto y entrenador/director técnico.
    (13, 3481),
    (56, 3481),

    -- Raúl González: adulto y entrenador/director técnico.
    (13, 3442),
    (56, 3442),

    -- Steve Nash: adulto y entrenador/director técnico.
    (13, 3467),
    (56, 3467)
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (32, 3462),
        (13, 3412),
        (13, 3342),
        (13, 3399),
        (13, 3432),
        (13, 3481), (56, 3481),
        (13, 3442), (56, 3442),
        (13, 3467), (56, 3467)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 045 fallida: % relaciones nuevas faltantes',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;
