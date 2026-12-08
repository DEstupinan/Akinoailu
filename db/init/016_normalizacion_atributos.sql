-- ============================================================
-- 016_normalizacion_atributos.sql
-- Normaliza atributos redundantes y corrige la clasificación Disney.
--
-- Se conservan los IDs de los atributos que permanecen.
-- Las relaciones redundantes se eliminan mediante ON DELETE CASCADE.
-- No modifica entidades, esquema ni lógica Prolog.
-- ============================================================

BEGIN;

-- 1. Disney: 3039 y 3040 representaban dos conjuntos disjuntos de
-- personajes Disney pese a sus preguntas equivalentes.
-- Se unifican en 3039. El atributo 3041 pasa a cubrir Disney + Pixar.
INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    (3039, 9),
    (3039, 66),
    (3039, 80),
    (3039, 117),
    (3039, 152),
    (3039, 256),
    (3039, 391),
    (3039, 422),
    (3039, 684),
    (3039, 740),
    (3039, 866),
    (3039, 875),
    (3039, 1099),
    (3039, 1178),
    (3039, 1377),
    (3039, 1384),
    (3039, 1435),
    (3039, 1473),
    (3039, 1538),
    (3039, 1550),
    (3039, 1838),
    (3039, 1889),
    (3039, 1955),
    (3039, 2124),
    (3039, 2196),
    (3041, 132),
    (3041, 154),
    (3041, 155),
    (3041, 160),
    (3041, 161),
    (3041, 165),
    (3041, 169),
    (3041, 174),
    (3041, 177),
    (3041, 182),
    (3041, 183),
    (3041, 188),
    (3041, 190),
    (3041, 192),
    (3041, 194),
    (3041, 196),
    (3041, 198),
    (3041, 200),
    (3041, 202),
    (3041, 207),
    (3041, 212),
    (3041, 224),
    (3041, 226),
    (3041, 229),
    (3041, 230),
    (3041, 234),
    (3041, 239),
    (3041, 252),
    (3041, 257),
    (3041, 267),
    (3041, 268),
    (3041, 269),
    (3041, 275),
    (3041, 279),
    (3041, 285),
    (3041, 290),
    (3041, 295),
    (3041, 298),
    (3041, 302),
    (3041, 305),
    (3041, 311),
    (3041, 313),
    (3041, 318),
    (3041, 324),
    (3041, 333),
    (3041, 344),
    (3041, 355),
    (3041, 361),
    (3041, 363),
    (3041, 376)
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

UPDATE atributos
SET pregunta = '¿Es un personaje de una producción de Disney?'
WHERE id = 3039;

UPDATE atributos
SET pregunta = '¿Es un personaje de una producción de Disney o Pixar?'
WHERE id = 3041;

-- 2. Hungry Days: las dos preguntas tenían exactamente los mismos
-- tres personajes. Se conserva una pregunta general sobre la campaña.
UPDATE atributos
SET nombre = 'aparece_en_hungry_days',
    pregunta = '¿Aparece en alguna campaña publicitaria de Hungry Days?'
WHERE id = 3075;

-- 3. El atributo "trabaja_en_filosofia" era un subconjunto exacto
-- de "es_filosofo" (16 de 16 coincidencias), sin casos exclusivos.
-- 4. Los tres personajes de The Witcher tenían ambas etiquetas;
-- se conserva la pregunta general de franquicia.
-- 5. Se elimina el atributo Disney duplicado tras consolidar sus filas.
DELETE FROM atributos
WHERE id IN (1320, 3040, 3076, 3183);

-- 6. Completa una relación afirmativa respaldada por la fuente oficial:
-- Charli D'Amelio es descrita por TikTok como creadora de la plataforma.
-- https://newsroom.tiktok.com/congratulations-charli-damelio-for-100-million-followers-paving-the-way-for-creators-everywhere/?lang=en
INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES (3226, 2258)
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

-- Comprobaciones transaccionales: si la cobertura no coincide con
-- el resultado esperado, se revierte toda la migración.
DO $$
DECLARE
    disney_count INTEGER;
    disney_pixar_count INTEGER;
BEGIN
    SELECT COUNT(*) INTO disney_count
    FROM entidad_atributo
    WHERE atributo_id = 3039;

    SELECT COUNT(*) INTO disney_pixar_count
    FROM entidad_atributo
    WHERE atributo_id = 3041;

    IF disney_count <> 75 THEN
        RAISE EXCEPTION
            'Cobertura Disney inesperada: se esperaban 75 relaciones y hay %',
            disney_count;
    END IF;

    IF disney_pixar_count <> 83 THEN
        RAISE EXCEPTION
            'Cobertura Disney/Pixar inesperada: se esperaban 83 relaciones y hay %',
            disney_pixar_count;
    END IF;

    IF EXISTS (
        SELECT 1 FROM atributos
        WHERE id IN (1320, 3040, 3076, 3183)
    ) THEN
        RAISE EXCEPTION 'Persisten atributos redundantes que debían eliminarse';
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM entidad_atributo
        WHERE atributo_id = 3226 AND entidad_id = 2258
    ) THEN
        RAISE EXCEPTION 'Falta la relación de creador de internet para Charli D’Amelio';
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM atributos
        WHERE id = 3075
          AND nombre = 'aparece_en_hungry_days'
    ) THEN
        RAISE EXCEPTION 'No se pudo normalizar el atributo Hungry Days';
    END IF;
END;
$$;

COMMIT;
