-- ============================================================
-- 015_enriquecimiento_popularidad_84_80.sql
-- Cuarta auditoría de omisiones, popularidad 84-80.
-- Relaciones comprobadas contra el catálogo actual y fuentes fiables.
-- ============================================================

-- Erling Haaland: perfil oficial del Manchester City lo identifica como
-- delantero y confirma su incorporación/continuidad en el club.
-- El atributo 3630 cubre pertenencia a un gran club europeo.
-- https://www.mancity.com/players/erling-haaland?lang=en

-- Indiana Jones: Lucasfilm lo describe como arqueólogo y héroe clásico
-- de aventuras. El catálogo no tiene atributo específico de arqueólogo;
-- se reutiliza es_explorador como categoría general compatible.
-- https://www.lucasfilm.com/productions/raiders-of-the-lost-ark/

-- Claudia Sheinbaum: ONU y fuentes institucionales documentan su formación
-- en Física, doctorado en Ingeniería en Energía y labor docente/investigadora.
-- También ejerce la Presidencia de México.
-- https://www.un.org/pga/79/claudia-sheinbaum-pardo/
-- https://www.exteriores.gob.es/Documents/FichasPais/MEXICO_FICHA%20PAIS.pdf

-- Luiz Inácio Lula da Silva: la galería oficial de expresidentes de Brasil
-- lo incluye como expresidente, por lo que corresponde el atributo genérico.
-- https://www.gov.br/secretariageral/pt-br/centrais-de-conteudo/biblioteca-da-pr/galeria-dos-ex-presidentes/luiz-inacio-lula-da-silva

-- Javier Milei: su formación y trayectoria profesional como economista
-- están documentadas por FEE y por la ficha país del Ministerio español.
-- https://fee.org/people/javier-milei/
-- https://www.exteriores.gob.es/Documents/FichasPais/ARGENTINA_FICHA%20PAIS.pdf

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    (3630, 97),   -- Erling Haaland: juega en Manchester City
    (1313, 99),   -- Indiana Jones: explorador/arquéologo
    (34, 99),     -- Indiana Jones: héroe de aventuras
    (44, 2513),   -- Claudia Sheinbaum: científica/investigadora
    (1317, 2513), -- Claudia Sheinbaum: física
    (74, 2513),   -- Claudia Sheinbaum: docente
    (3272, 2513), -- Claudia Sheinbaum: presidenta de México
    (3272, 3978), -- Lula da Silva: ha sido presidente
    (1309, 2401)  -- Javier Milei: economista
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (3630, 97),
        (1313, 99),
        (34, 99),
        (44, 2513),
        (1317, 2513),
        (74, 2513),
        (3272, 2513),
        (3272, 3978),
        (1309, 2401)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Faltan % relaciones del enriquecimiento de popularidad 84-80',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;
