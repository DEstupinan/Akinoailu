-- ============================================================
-- 041_auditoria_calidad_y_popularidad_55.sql
-- Auditoría de cobertura para perfiles seleccionados de popularidad 55.
-- ============================================================

-- Fuentes:
-- Hobbes es un tigre y compañero de Calvin; su naturaleza real o de peluche es deliberadamente ambigua.
-- https://syndication.andrewsmcmeel.com/features/calvin-and-hobbes/
-- Sherezade es la narradora que cuenta historias durante mil y una noches.
-- https://escholarship.org/content/qt05p5h8zd/qt05p5h8zd_noSplash_f4d7891b12282b9892a4b94d85494199.pdf
-- Carlos J. Finlay fue médico, investigador y jefe sanitario de Cuba.
-- https://www.unesco.org/en/prizes/carlos-j-finlay/about
-- Faker es adulto, jugador profesional y líder de su equipo de esports.
-- https://www.mcst.go.kr/english/policy/kocis/newsView.jsp?pSeq=200
-- Kid Chocolate fue boxeador profesional cubano y campeón mundial.
-- https://wbcboxing.com/en/on-this-day-kid-chocolate-became-world-champion/
-- Krampus es una criatura folclórica que amenaza y castiga a los niños.
-- https://blogs.loc.gov/folklife/2025/12/krampus-origins-and-development-of-a-winter-devil/
-- Sam Altman es adulto y CEO/cofundador de OpenAI.
-- https://forum.openai.com/public/videos/event-replay-sam-altman-on-building-the-future-of-ai-2026-04-06
-- Simbad es un navegante humano y protagonista de relatos de aventuras.
-- https://www.britannica.com/topic/Sinbad-the-Sailor
-- Teresa de Calcuta fue adulta y fundadora de las Misioneras de la Caridad.
-- https://missionariesofcharity.org/about-us/mother-teresa/

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    -- Hobbes: tigre parlante en el mundo imaginativo de Calvin.
    (3257, 2784),
    (31, 2784),

    -- Sherezade: adulta y protagonista del marco narrativo de Las mil y una noches.
    (13, 2875),
    (31, 2875),

    -- Carlos Finlay: adulto y líder sanitario; ya constan médico y científico.
    (13, 2747),
    (39, 2747),

    -- Faker: adulto y líder de equipo; ya consta como deportista de esports.
    (13, 2773),
    (39, 2773),

    -- Kid Chocolate: adulto; ya consta como boxeador profesional.
    (13, 2812),

    -- Krampus: antagonista y villano de la tradición folclórica.
    (32, 2815),
    (33, 2815),

    -- Sam Altman: adulto y líder empresarial.
    (13, 2870),
    (39, 2870),

    -- Simbad: humano y adulto; ya consta como explorador y protagonista.
    (4, 2881),
    (13, 2881),

    -- Teresa de Calcuta: adulta y líder/fundadora de una congregación.
    (13, 2889),
    (39, 2889)
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (3257, 2784), (31, 2784),
        (13, 2875), (31, 2875),
        (13, 2747), (39, 2747),
        (13, 2773), (39, 2773),
        (13, 2812),
        (32, 2815), (33, 2815),
        (13, 2870), (39, 2870),
        (4, 2881), (13, 2881),
        (13, 2889), (39, 2889)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 041 fallida: % relaciones nuevas faltantes',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;
