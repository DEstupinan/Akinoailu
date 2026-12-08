-- ============================================================
-- 017_auditoria_calidad_y_popularidad_79.sql
-- Depuración y enriquecimiento de personajes con popularidad 79.
--
-- Se priorizan correcciones de datos falsos, eliminación de
-- redundancias geográficas/temporales y atributos distintivos.
-- ============================================================

-- Fuentes de verificación:
-- Encanto: Bruno tiene visión del futuro; Isabela crea plantas y flores;
-- Luisa tiene superfuerza; Mirabel no recibió don mágico.
-- https://news.disney.com/introducing-encanto
-- Mérida es princesa y arquera:
-- https://www.pixar.com/brave
-- Raya es una luchadora experta y su arma característica es una espada:
-- https://disneyanimation.com/kumandra/
-- Maui es semidiós cambiaformas y usa un anzuelo mágico:
-- https://d23.com/meet-the-characters-of-moana-2/
-- Tiana logra abrir su propio restaurante:
-- https://princess.disney.com/tiana
-- Pocahontas es líder de la tribu Powhatan:
-- https://princess.disney.com/pocahontas
-- Quevedo nació en Madrid, España:
-- https://www.sgae.es/noticia/el-rapero-quevedo-nuevo-socio-de-sgae/
-- Borges nació en Buenos Aires en 1899:
-- https://www.loc.gov/item/n79007035/jorge-luis-borges-argentina-1899-1986/
-- Wisin y Yandel nacieron en Cayey, Puerto Rico:
-- https://www.allmusic.com/artist/mn0000954089
-- https://www.puertorico.com/es/people/yandel
-- Farruko nació en Bayamón, Puerto Rico:
-- https://www.sonymusiclatin.com/artists/farruko/
-- Myke Towers nació en Río Piedras, Puerto Rico:
-- https://www.allmusic.com/artist/myke-towers-mn0003690093
-- Luis Miguel nació en San Juan, Puerto Rico:
-- https://www.puertorico.com/es/people/luis-miguel

BEGIN;

-- Datos no sustentados o contradictorios.
DELETE FROM entidad_atributo
WHERE (atributo_id, entidad_id) IN (
    (14, 209),    -- Alex: no hay edad canónica que permita afirmar que es menor
    (5, 181),     -- Gintoki: es humano, no animal
    (124, 181),   -- Gintama no es una ambientación de terror
    (1875, 2826)  -- Luis Miguel nació en Puerto Rico, no en México
);

-- Redundancias: un país/ciudad de nacimiento ya determina la región
-- o el siglo, por lo que la pregunta más general no aporta distinción.
DELETE FROM entidad_atributo
WHERE (atributo_id, entidad_id) IN (
    (3625, 197),  -- Quevedo: ya consta que nació en España
    (2162, 2030), -- Borges: ya consta que nació en el siglo XIX
    (3628, 176),  -- Don Omar: ya consta Puerto Rico
    (3628, 180),  -- Farruko: ya consta Puerto Rico
    (3628, 193),  -- Myke Towers: ya consta Río Piedras, Puerto Rico
    (3628, 199),  -- Sech: ya consta Panamá
    (3628, 203),  -- Wisin: ya consta Puerto Rico
    (3628, 205)   -- Yandel: ya consta Puerto Rico
);

-- Enriquecimiento con atributos existentes y específicos.
INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    (3351, 2826), -- Luis Miguel: nació en Puerto Rico
    (3225, 202),  -- Tiana: cocinera profesional
    (40, 194),    -- Mérida: princesa
    (3450, 194),  -- Mérida: utiliza arco
    (1313, 194),  -- Mérida: exploradora/aventurera
    (3248, 198),  -- Raya: destaca en combate cuerpo a cuerpo
    (3454, 198),  -- Raya: utiliza espada
    (3404, 190),  -- Maui: puede cambiar de forma
    (3451, 190),  -- Maui: utiliza su anzuelo como arma
    (39, 196)     -- Pocahontas: líder de la tribu Powhatan
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
    relaciones_indebidas INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (3351, 2826),
        (3225, 202),
        (40, 194),
        (3450, 194),
        (1313, 194),
        (3248, 198),
        (3454, 198),
        (3404, 190),
        (3451, 190),
        (39, 196)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1 FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    SELECT COUNT(*)
    INTO relaciones_indebidas
    FROM (VALUES
        (14, 209),
        (5, 181),
        (124, 181),
        (1875, 2826),
        (3625, 197),
        (2162, 2030),
        (3628, 176),
        (3628, 180),
        (3628, 193),
        (3628, 199),
        (3628, 203),
        (3628, 205)
    ) AS retiradas(atributo_id, entidad_id)
    WHERE EXISTS (
        SELECT 1 FROM entidad_atributo ea
        WHERE ea.atributo_id = retiradas.atributo_id
          AND ea.entidad_id = retiradas.entidad_id
    );

    IF relaciones_faltantes <> 0 OR relaciones_indebidas <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 017 fallida: % relaciones nuevas faltantes y % relaciones retiradas aún presentes',
            relaciones_faltantes, relaciones_indebidas;
    END IF;
END;
$$;

COMMIT;
