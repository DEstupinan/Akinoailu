-- ============================================================
-- 040_auditoria_calidad_y_popularidad_56.sql
-- Auditoría de cobertura para perfiles seleccionados de popularidad 56.
-- ============================================================

-- Fuentes:
-- José Lezama Lima fue poeta, ensayista y novelista cubano.
-- https://poets.org/poet/jose-lezama-lima
-- Ricitos de Oro es una niña humana en el cuento tradicional.
-- https://www.britannica.com/topic/Goldilocks-and-the-Three-Bears
-- Zipi es un niño estudiante y protagonista del cómic español.
-- https://www.cervantes.es/bibliotecas_documentacion_espanol/creadores/escobar.htm
-- Eddie Guerrero fue luchador profesional de WWE.
-- https://www.wwe.com/superstars/eddieguerrero
-- Mortadelo es un agente secreto adulto con capacidad de disfrazarse.
-- https://www.paf.com/mortadelo-y-filemon/personajes
-- Nicolás Guillén fue poeta y periodista cubano.
-- https://www.loc.gov/item/n50018817/nicolas-guillen-cuba-1902-1989/
-- Valkyrae es creadora de contenido de YouTube y copropietaria de 100 Thieves.
-- https://100thieves.com/pages/valkyraes-bio

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    -- José Lezama Lima: poeta; ya consta como escritor.
    (3556, 2658),

    -- Ricitos de Oro: humana; ya consta como menor y protagonista.
    (4, 2692),

    -- Zipi: humano y estudiante.
    (4, 2728),
    (1171, 2728),

    -- Eddie Guerrero: adulto; ya consta como luchador profesional.
    (13, 2631),

    -- Mortadelo: adulto, agente secreto y capaz de cambiar de apariencia.
    (13, 2680),
    (3258, 2680),
    (3404, 2680),

    -- Nicolás Guillén: periodista; ya consta como escritor y poeta.
    (72, 2683),

    -- Valkyrae: youtuber y empresaria/copropietaria.
    (68, 2716),
    (46, 2716)
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (3556, 2658),
        (4, 2692),
        (4, 2728), (1171, 2728),
        (13, 2631),
        (13, 2680), (3258, 2680), (3404, 2680),
        (72, 2683),
        (68, 2716), (46, 2716)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 040 fallida: % relaciones nuevas faltantes',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;
