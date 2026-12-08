-- ============================================================
-- 039_auditoria_calidad_y_popularidad_57.sql
-- Auditoría de cobertura para perfiles seleccionados de popularidad 57.
-- ============================================================

-- Fuentes:
-- Condorito es un cóndor antropomórfico y personaje central de su historieta.
-- https://www.memoriachilena.gob.cl/602/w3-article-3343.html
-- El Lobo Feroz es un animal parlante y antagonista de cuentos tradicionales.
-- https://www.britannica.com/topic/Little-Red-Riding-Hood
-- Gustavo Petro es adulto, presidente y dirigente político colombiano.
-- https://www.presidencia.gov.co/gobierno/Paginas/presidente.aspx
-- Hit-Girl es una menor entrenada para el combate y el asesinato.
-- https://imagecomics.com/comics/series/kick-ass
-- Dave Lizewski es un adolescente humano que se convierte en Kick-Ass.
-- https://imagecomics.com/comics/releases/kick-ass-the-dave-lizewski-years-book-1-tp
-- Judge Dredd es el protagonista de su serie de cómics.
-- https://www.2000ad.com/characters/judge-dredd/
-- V es el protagonista enmascarado de V for Vendetta.
-- https://www.dc.com/graphic-novels/v-for-vendetta
-- Stan Lee fue escritor, editor, productor y actor.
-- https://www.televisionacademy.com/bios/stan-lee

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    -- Condorito: protagonista de su historieta.
    (31, 2515),

    -- Lobo Feroz: animal antropomórfico y parlante, antagonista y villano.
    (1527, 2523),
    (3257, 2523),
    (32, 2523),
    (33, 2523),

    -- Gustavo Petro: adulto, líder y presidente.
    (13, 2535),
    (39, 2535),
    (3272, 2535),

    -- Hit-Girl: protagonista y asesina entrenada.
    (31, 2540),
    (3219, 2540),

    -- Kick-Ass: humano y adolescente.
    (4, 2552),
    (14, 2552),

    -- Judge Dredd: protagonista de su serie.
    (31, 2549),

    -- V: adulto y protagonista.
    (13, 2597),
    (31, 2597),

    -- Stan Lee: actor, escritor y productor.
    (61, 2587),
    (63, 2587),
    (2220, 2587)
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (31, 2515),
        (1527, 2523), (3257, 2523), (32, 2523), (33, 2523),
        (13, 2535), (39, 2535), (3272, 2535),
        (31, 2540), (3219, 2540),
        (4, 2552), (14, 2552),
        (31, 2549),
        (13, 2597), (31, 2597),
        (61, 2587), (63, 2587), (2220, 2587)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 039 fallida: % relaciones nuevas faltantes',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;
