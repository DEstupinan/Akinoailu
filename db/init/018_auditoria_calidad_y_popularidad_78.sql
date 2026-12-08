-- ============================================================
-- 018_auditoria_calidad_y_popularidad_78.sql
-- Revisión de perfiles con popularidad 78: errores, solapamientos
-- y atributos específicos que faltaban.
-- ============================================================

-- Fuentes:
-- Keanu Reeves nació en Beirut, Líbano, no en Canadá:
-- https://www.biography.com/actors/keanu-reeves
-- Bizarrap es productor musical y DJ, no cantante:
-- https://www.allmusic.com/artist/dj-bizarrap-mn0003917101
-- https://www.efe.com/cultura/2023-01-13/bizarrap-el-productor-del-momento-del-que-todo-el-mundo-habla/
-- Forrest fue estrella de fútbol americano, sirvió en Vietnam y ganó
-- el campeonato internacional de tenis de mesa:
-- https://www.paramount.com/movies/forrest-gump
-- Flynn Rider es presentado por Disney como bandido buscado:
-- https://movies.disney.com/tangled
-- Nicki Nicole nació en Rosario, Argentina:
-- https://www.allmusic.com/artist/nicki-nicole-mn0003943318/biography
-- Big Mom es madre de una familia numerosa de 85 hijos:
-- https://onepiece.fandom.com/wiki/Charlotte_Family
-- Lil Wayne es rapero, ganador de cinco Grammy y fundador de Young Money:
-- https://www.grammy.com/artists/lil-wayne/4037

BEGIN;

-- Keanu Reeves nació en Beirut, Líbano; el dato de Canadá era falso.
DELETE FROM entidad_atributo
WHERE (atributo_id, entidad_id) IN (
    (1868, 238) -- nació en Canadá
);

-- Bizarrap es productor/DJ, no un cantante acreditado como intérprete vocal.
DELETE FROM entidad_atributo
WHERE (atributo_id, entidad_id) IN (
    (58, 214) -- es cantante
);

-- Preguntas solapadas: género paraguas cuando ya existe el subgénero
-- concreto que lo define en estos perfiles.
DELETE FROM entidad_atributo
WHERE (atributo_id, entidad_id) IN (
    (3293, 210), -- Anitta: ya consta reguetón
    (3293, 211), -- Becky G: ya consta reguetón
    (3293, 214), -- Bizarrap: ya consta trap latino
    (3293, 220), -- Duki: ya consta trap latino
    (3293, 248), -- Natti Natasha: ya consta reguetón
    (3293, 249), -- Nicki Nicole: ya consta trap latino
    (3293, 253), -- Sebastián Yatra: ya consta reguetón
    (3625, 264), -- Vito Corleone: ya consta Italia como país de nacimiento
    (1168, 240)  -- Kurisu: ya está clasificada como personaje principal de anime
);

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    (3626, 238), -- Keanu Reeves: nació en Asia/Oriente Medio (Beirut, Líbano)
    (2220, 214), -- Bizarrap: productor musical
    (1876, 214), -- Bizarrap: nació en Argentina
    (49, 225),   -- Forrest Gump: destacado en fútbol y tenis de mesa
    (3247, 224), -- Flynn Rider: ladrón/bandido
    (37, 234),   -- Jafar: utiliza magia
    (1876, 249), -- Nicki Nicole: nació en Argentina
    (3249, 213), -- Big Mom: madre
    (3264, 243), -- Lil Wayne: rapero
    (2220, 243), -- Lil Wayne: productor musical
    (46, 243)    -- Lil Wayne: fundador de Young Money / empresario
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
    relaciones_indebidas INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (3626, 238),
        (2220, 214),
        (1876, 214),
        (49, 225),
        (3247, 224),
        (37, 234),
        (1876, 249),
        (3249, 213),
        (3264, 243),
        (2220, 243),
        (46, 243)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1 FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    SELECT COUNT(*)
    INTO relaciones_indebidas
    FROM (VALUES
        (1868, 238),
        (58, 214),
        (3293, 210),
        (3293, 211),
        (3293, 214),
        (3293, 220),
        (3293, 248),
        (3293, 249),
        (3293, 253),
        (3625, 264),
        (1168, 240)
    ) AS retiradas(atributo_id, entidad_id)
    WHERE EXISTS (
        SELECT 1 FROM entidad_atributo ea
        WHERE ea.atributo_id = retiradas.atributo_id
          AND ea.entidad_id = retiradas.entidad_id
    );

    IF relaciones_faltantes <> 0 OR relaciones_indebidas <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 018 fallida: % relaciones nuevas faltantes y % relaciones retiradas aún presentes',
            relaciones_faltantes, relaciones_indebidas;
    END IF;
END;
$$;

COMMIT;
