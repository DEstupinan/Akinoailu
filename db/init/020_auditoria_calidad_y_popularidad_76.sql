-- ============================================================
-- 020_auditoria_calidad_y_popularidad_76.sql
-- Auditoría de perfiles con popularidad 76: errores de identidad,
-- redundancias de ubicación y omisiones de rasgos distintivos.
-- ============================================================

-- Fuentes:
-- Hiro Hamada es un prodigio de la robótica:
-- https://movies.disney.com/big-hero-6/
-- Chayanne es cantante, bailarín y actor; nació en Río Piedras:
-- https://prpop.org/biografias/chayanne/
-- Pedro Infante nació en Mazatlán, México, y fue actor y cantante:
-- https://sic.cultura.gob.mx/ficha.php?table=cineasta&table_id=141
-- Salma Hayek nació en México y es de ascendencia mexicana y libanesa:
-- https://www.biography.com/actors/salma-hayek
-- Porfirio Díaz nació en Oaxaca, México:
-- https://www.ordenjuridico.gob.mx/Documentos/Estatal/Estado%20de%20Mexico/wo53078.pdf
-- Enrique Peña Nieto nació en Atlacomulco, Estado de México:
-- https://www.cidob.org/lider-politico/enrique-pena-nieto
-- Emiliano Zapata ya fue corregido en el módulo 019; este módulo no
-- vuelve a modificarlo.

BEGIN;

-- Clasificaciones de origen incompatibles con los datos biográficos.
DELETE FROM entidad_atributo
WHERE (atributo_id, entidad_id) IN (
    (109, 3289), -- Salma Hayek: origen mexicano/libanés, no estadounidense
    (109, 4009), -- Porfirio Díaz: mexicano
    (109, 5341)  -- Enrique Peña Nieto: mexicano
);

-- Ubicación de nacimiento redundante cuando ya consta el país.
DELETE FROM entidad_atributo
WHERE (atributo_id, entidad_id) IN (
    (3628, 327), -- Chayanne: ya consta Puerto Rico
    (3628, 356), -- Oscar D'León: ya consta Venezuela
    (3628, 2568),-- Nicolás Maduro: ya consta Venezuela
    (3625, 336), -- Isabel Pantoja: ya consta España
    (3625, 367), -- Rocío Dúrcal: ya consta España
    (3625, 368)  -- Rocío Jurado: ya consta España
);

-- Relaciones que no se sostienen o son demasiado categóricas.
DELETE FROM entidad_atributo
WHERE (atributo_id, entidad_id) IN (
    (4, 372),    -- Siren Head no es humano
    (40, 375),   -- Tyrion pertenece a la nobleza, no a una familia real
    (14, 335),   -- Huggy Wuggy: no hay edad canónica que lo clasifique como menor
    (14, 340)    -- Jonesy: no hay edad canónica que lo clasifique como menor
);

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    (4, 323),    -- Annie Leonhart: humana
    (36, 323),   -- Annie: poder de transformación titánica
    (3404, 323), -- Annie: puede transformarse en Titán Hembra
    (3248, 323), -- Annie: experta en combate cuerpo a cuerpo
    (4, 331),    -- Dwight Schrute: humano
    (4, 333),    -- Hiro Hamada: humano
    (45, 333),   -- Hiro: inventor/creador de tecnología robótica
    (3244, 333), -- Hiro: genio/prodigio de la robótica
    (4, 320),    -- Akainu: humano
    (36, 320),   -- Akainu: poder de la fruta Magu Magu
    (4, 378),    -- Zeke Jaeger: humano
    (36, 378),   -- Zeke: poder de transformación titánica
    (3404, 378), -- Zeke: puede transformarse en Titán Bestia
    (36, 345),   -- Katsuki Bakugo: don explosivo
    (1527, 344), -- Judy Hopps: coneja antropomórfica
    (1527, 355), -- Nick Wilde: zorro antropomórfico
    (1527, 361), -- Pepito Grillo: insecto antropomórfico
    (5, 365),    -- Rex: dinosaurio de juguete, personaje basado en animal
    (1527, 365), -- Rex: animal antropomórfico
    (6, 360),    -- Pennywise: entidad sobrenatural
    (6, 362),    -- Pinhead: entidad sobrenatural
    (4, 351),    -- Michael Myers: humano
    (1875, 358), -- Pedro Infante: nació en México
    (61, 327),   -- Chayanne: actor
    (61, 341),   -- Jorge Negrete: actor
    (61, 358),   -- Pedro Infante: actor
    (2220, 3289),-- Salma Hayek: productora
    (62, 3289)   -- Salma Hayek: directora
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
    relaciones_indebidas INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (4, 323), (36, 323), (3404, 323), (3248, 323),
        (4, 331), (4, 333), (45, 333), (3244, 333),
        (4, 320), (36, 320), (4, 378), (36, 378), (3404, 378),
        (36, 345), (1527, 344), (1527, 355), (1527, 361),
        (5, 365), (1527, 365), (6, 360), (6, 362), (4, 351),
        (1875, 358), (61, 327), (61, 341), (61, 358),
        (2220, 3289), (62, 3289)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1 FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    SELECT COUNT(*)
    INTO relaciones_indebidas
    FROM (VALUES
        (109, 3289), (109, 4009), (109, 5341),
        (3628, 327), (3628, 356), (3628, 2568),
        (3625, 336), (3625, 367), (3625, 368),
        (4, 372), (40, 375), (14, 335), (14, 340)
    ) AS retiradas(atributo_id, entidad_id)
    WHERE EXISTS (
        SELECT 1 FROM entidad_atributo ea
        WHERE ea.atributo_id = retiradas.atributo_id
          AND ea.entidad_id = retiradas.entidad_id
    );

    IF relaciones_faltantes <> 0 OR relaciones_indebidas <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 020 fallida: % relaciones nuevas faltantes y % relaciones retiradas aún presentes',
            relaciones_faltantes, relaciones_indebidas;
    END IF;
END;
$$;

COMMIT;
