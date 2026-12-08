-- ============================================================
-- 037_auditoria_calidad_y_popularidad_59.sql
-- Auditoría de cobertura para perfiles seleccionados de popularidad 59.
-- ============================================================

-- Fuentes:
-- Amaterasu es una deidad que utiliza el Pincel Celestial.
-- https://static.capcom.com/okami/manuals/Wii_Okami_Manual.pdf
-- Beth Harmon descubre su talento para el ajedrez desde niña y se convierte en prodigio.
-- https://media.netflix.com/en/only-on-netflix/80234304
-- Dorian Gray conserva una juventud sobrenatural gracias a su retrato.
-- https://www.themorgan.org/collection/oscar-wilde/the-picture-of-dorian-gray
-- Joe Goldberg es un asesino serial y protagonista de You.
-- https://www.netflix.com/tudum/articles/you-season-4-ending
-- Rorschach es un vigilante humano y detective dentro de Watchmen.
-- https://www.dc.com/graphic-novels/rorschach-2020/rorschach

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    -- Amaterasu: utiliza el Pincel Celestial; ya consta como deidad y ser sobrenatural.
    (37, 2248),

    -- Beth Harmon: humana, menor durante su infancia, adulta y jugadora de ajedrez.
    (4, 2253),
    (14, 2253),
    (13, 2253),
    (1859, 2253),

    -- Dorian Gray: humano adulto con longevidad/inmortalidad sobrenatural.
    (4, 2265),
    (13, 2265),
    (103, 2265),

    -- Joe Goldberg: humano adulto, antagonista y villano además de protagonista.
    (4, 2294),
    (13, 2294),
    (32, 2294),
    (33, 2294),

    -- Rorschach: humano adulto; ya constan su condición de detective y luchador.
    (4, 2334),
    (13, 2334)
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (37, 2248),
        (4, 2253), (14, 2253), (13, 2253), (1859, 2253),
        (4, 2265), (13, 2265), (103, 2265),
        (4, 2294), (13, 2294), (32, 2294), (33, 2294),
        (4, 2334), (13, 2334)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 037 fallida: % relaciones nuevas faltantes',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;
