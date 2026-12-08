-- ============================================================
-- 042_auditoria_calidad_y_popularidad_54.sql
-- Auditoría de cobertura para perfiles seleccionados de popularidad 54.
-- ============================================================

-- Fuentes:
-- El chupacabras es una criatura mítica moderna de la tradición americana.
-- https://www.amnh.org/explore/ology/ology-cards/281-chupacabra
-- Bigfoot/Sasquatch es una criatura críptida del folclore norteamericano.
-- https://www.britannica.com/topic/Bigfoot
-- Pol Pot fue el líder revolucionario del Khmer Rouge.
-- https://www.clintonlibrary.gov/research/archives/finding-aids/pol-pot-cambodian-dictator
-- Chris Benoit fue luchador profesional canadiense.
-- https://wrestlingdb.org/wrestlers/chris-benoit/
-- El Coco es una criatura mitológica y folclórica que asusta a los niños.
-- https://www.atheneadigital.net/article/view/v18-n2-delcampo-ruiz
-- Hosni Mubarak fue adulto, militar, líder y presidente de Egipto.
-- https://www.presidency.eg/en/الرئاسة/الرؤساء-السابقون/حسني-مبارك/

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    -- Chupacabras: criatura sobrenatural del folclore.
    (6, 2938),

    -- Bigfoot: criatura animal críptida.
    (5, 3019),

    -- Pol Pot: adulto y líder político.
    (13, 3020),
    (39, 3020),

    -- Chris Benoit: adulto; ya consta como luchador profesional.
    (13, 2934),

    -- El Coco: villano folclórico; ya consta como antagonista y monstruo.
    (33, 2950),

    -- Hosni Mubarak: adulto, líder, militar y antiguo presidente.
    (13, 2964),
    (39, 2964),
    (43, 2964),
    (3272, 2964)
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (6, 2938),
        (5, 3019),
        (13, 3020), (39, 3020),
        (13, 2934),
        (33, 2950),
        (13, 2964), (39, 2964), (43, 2964), (3272, 2964)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 042 fallida: % relaciones nuevas faltantes',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;
