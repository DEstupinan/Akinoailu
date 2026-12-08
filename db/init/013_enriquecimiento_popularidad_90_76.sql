-- ===== 013_enriquecimiento_popularidad_90_89.sql =====

-- ============================================================
-- 013_enriquecimiento_popularidad_90_89.sql
-- Segunda auditoría focalizada de omisiones en personajes populares.
--
-- Solo se agregan relaciones afirmativas respaldadas por fuentes.
-- Se reutilizan atributos existentes; no se modifica el esquema.
-- ============================================================

-- Diego Maradona (popularidad 97): además de futbolista, fue entrenador.
-- AFA lo identifica como director técnico de Gimnasia (2020).
-- FIFA registra que dirigió a Argentina en Sudáfrica 2010.
-- https://www.afa.com.ar/es_LA/posts/hasta-siempre-diego
-- https://inside.fifa.com/en/news/a-tribute-to-diego-maradona

-- Batman (96): Bruce Wayne dirige Wayne Enterprises.
-- Perfil oficial de DC:
-- https://www.dc.com/characters/batman

-- Darth Vader (95): fue Anakin Skywalker, Caballero Jedi antes de caer al
-- lado oscuro; el atributo pregunta si fue entrenado como Jedi.
-- Databank oficial de Star Wars:
-- https://www.starwars.com/databank/darth-vader

-- Iron Man (93): la biografía oficial de Marvel identifica a Tony Stark
-- como inventor y describe la creación de su armadura.
-- https://cdn.marvel.com/u/prod/marvel/i/pdf/MMRPG_MarvelRivals_20241220.pdf

-- Sonic (92): SEGA lo describe como erizo azul que ayuda a quien está
-- en problemas. Su diseño y comportamiento son antropomórficos.
-- https://www.segasammy.co.jp/en/segasami/85088/

-- Luigi (90): Nintendo lo identifica como hermano menor de Mario y héroe.
-- https://play.nintendo.com/news-tips/news/learn-more-mushroom-kingdom-friends/
-- https://play.nintendo.com/media/videos/meet-luigi/

-- Donald Trump (90): la Biblioteca Presidencial indica que presentó y
-- produjo The Apprentice, que tiene cinco hijos y que obtuvo la nominación
-- republicana. La relación de partido se conserva como pertenencia histórica.
-- https://www.trumplibrary.gov/trumps/president-donald-j-trump

-- Lamine Yamal (89): el perfil oficial del FC Barcelona indica que puede
-- jugar como extremo derecho.
-- https://www.fcbarcelona.com/en/football/first-team/jugadores/129404/lamine-yamal


BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    (56, 14),    -- Diego Maradona: entrenador/director técnico
    (46, 12),    -- Batman: Bruce Wayne es empresario
    (1848, 13),  -- Darth Vader: Anakin fue Jedi
    (45, 21),    -- Iron Man: Tony Stark es inventor
    (1527, 28),  -- Sonic: erizo antropomórfico
    (34, 28),    -- Sonic: héroe
    (3596, 37),  -- Luigi: hermano menor de Mario
    (34, 37),    -- Luigi: héroe
    (67, 46),    -- Donald Trump: presentador de The Apprentice
    (2220, 46),  -- Donald Trump: productor de The Apprentice
    (3259, 46),  -- Donald Trump: padre
    (3533, 46),  -- Donald Trump: afiliación al Partido Republicano
    (3563, 718)  -- Lamine Yamal: extremo
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

-- Verificación transaccional: todos los enlaces de esta tanda deben
-- existir al terminar la inserción, incluso al repetir el init.
DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (56, 14),
        (46, 12),
        (1848, 13),
        (45, 21),
        (1527, 28),
        (34, 28),
        (3596, 37),
        (34, 37),
        (67, 46),
        (2220, 46),
        (3259, 46),
        (3533, 46),
        (3563, 718)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Faltan % relaciones del enriquecimiento de popularidad 90-89',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;


-- ===== 014_enriquecimiento_popularidad_88_85.sql =====

-- ============================================================
-- 014_enriquecimiento_popularidad_88_85.sql
-- Auditoría de cobertura para personajes con popularidad 88-85.
--
-- Se agregan únicamente relaciones claras y respaldadas por fuentes.
-- No se crean atributos ni se fuerzan cuotas de relaciones por personaje.
-- ============================================================

-- Bugs Bunny: personaje de Warner Bros. Animation / Looney Tunes.
-- Warner Bros. identifica Looney Tunes como parte de su catálogo oficial.
-- https://www.warnerbros.co.jp/character/

-- David Beckham: cofundador y copropietario de Inter Miami; fundador de
-- Studio 99, productora de documentales, series y formatos audiovisuales.
-- Biografía oficial:
-- https://www.davidbeckham.com/about

-- Justin Bieber: compositor acreditado en canciones propias, y ganador
-- de dos premios Grammy según la Recording Academy.
-- https://www.grammy.com/artists/justin-bieber/10220

-- Lara Croft: el sitio oficial de Tomb Raider la describe explícitamente
-- como arqueóloga y aventurera; el catálogo no tiene atributo arqueóloga,
-- pero sí es_explorador, que corresponde a su actividad de exploración.
-- https://www.tombraider.com/lara-croft

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    (1633, 44),  -- Bugs Bunny: pertenece a una producción de Warner Bros.
    (46, 62),    -- David Beckham: empresario / copropietario de Inter Miami
    (2220, 62),  -- David Beckham: fundador de Studio 99, productora
    (59, 236),   -- Justin Bieber: compositor
    (3465, 236), -- Justin Bieber: ganador de premios Grammy
    (1313, 71)   -- Lara Croft: exploradora
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (1633, 44),
        (46, 62),
        (2220, 62),
        (59, 236),
        (3465, 236),
        (1313, 71)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Faltan % relaciones del enriquecimiento de popularidad 88-85',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;


-- ===== 015_enriquecimiento_popularidad_84_80.sql =====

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


-- ===== 016_auditoria_calidad_y_popularidad_79.sql =====

-- ============================================================
-- 016_auditoria_calidad_y_popularidad_79.sql
-- Correcciones de calidad en perfiles ya revisados y nueva pasada 79.
--
-- Criterio: priorizar atributos específicos y útiles para distinguir;
-- retirar relaciones erróneas o redundantes cuando ya existe una
-- relación más precisa que responde la misma dimensión.
-- ============================================================

-- Correcciones de calidad en personajes revisados:
-- Justin Bieber nació en Canadá; no corresponde clasificarlo como de
-- origen estadounidense. Su nacimiento en Canadá ya está registrado.
-- Ethan Hunt es agente encubierto de la IMF: se reemplaza el atributo
-- ambiguo de detective/investigador por el específico de espía.
-- John Wick es un asesino profesional; "delincuente" era demasiado
-- genérico y se sustituye por rasgos más descriptivos de su perfil.
-- En Beckham y Lamine se elimina "nació en Europa" cuando ya se conoce
-- el país exacto. En Trump y Bieber se elimina la región continental
-- redundante cuando ya consta el país de nacimiento.

-- Fuentes:
-- Justin Bieber nació en London, Ontario, Canadá:
-- https://www.allmusic.com/artist/justin-bieber-mn0002165952/
-- Ethan Hunt es agente de la IMF:
-- https://www.paramountpictures.com/movies/mission-impossible-rogue-nation
-- John Wick es un exasesino profesional:
-- https://www.youtube.com/watch?v=2AUmvWm5ZDQ
-- John Wick destaca por entrenamiento marcial y armas:
-- https://goldenglobes.com/articles/hitting-hitman-keanu-back-thirds/
-- Darth Vader es un personaje de Star Wars:
-- https://www.starwars.com/databank/darth-vader
-- Apollo Creed es campeón mundial de peso pesado y Adonis sigue sus pasos
-- en el boxeo, según el tráiler oficial de MGM:
-- https://www.youtube.com/watch?v=N__-Apy1NjQ

BEGIN;

DELETE FROM entidad_atributo
WHERE (atributo_id, entidad_id) IN (
    (109, 236),   -- Justin Bieber: origen estadounidense (incorrecto)
    (75, 179),    -- Ethan Hunt: detective/investigador (ambiguo)
    (76, 187),    -- John Wick: delincuente (demasiado genérico)
    (3625, 62),   -- David Beckham: nació en Europa (ya consta Reino Unido)
    (3625, 718),  -- Lamine Yamal: nació en Europa (ya consta España)
    (3229, 46),   -- Donald Trump: región continental (ya consta EE. UU.)
    (3229, 236)   -- Justin Bieber: región continental (ya consta Canadá)
);

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    (3258, 179), -- Ethan Hunt: es o fue espía
    (3219, 187), -- John Wick: asesino profesional
    (3248, 187), -- John Wick: destaca en combate cuerpo a cuerpo
    (3452, 187), -- John Wick: utiliza armas de fuego
    (3172, 13),  -- Darth Vader: aparece en Star Wars
    (2218, 171), -- Apollo Creed: boxeador
    (3259, 171), -- Apollo Creed: padre de Adonis Creed
    (2218, 208)  -- Adonis Creed: boxeador
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

-- Verificación de relaciones añadidas y correcciones de calidad.
DO $$
DECLARE
    relaciones_faltantes INTEGER;
    relaciones_erroneas INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (3258, 179),
        (3219, 187),
        (3248, 187),
        (3452, 187),
        (3172, 13),
        (2218, 171),
        (3259, 171),
        (2218, 208)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    SELECT COUNT(*)
    INTO relaciones_erroneas
    FROM (VALUES
        (109, 236),
        (75, 179),
        (76, 187),
        (3625, 62),
        (3625, 718),
        (3229, 46),
        (3229, 236)
    ) AS retiradas(atributo_id, entidad_id)
    WHERE EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = retiradas.atributo_id
          AND ea.entidad_id = retiradas.entidad_id
    );

    IF relaciones_faltantes <> 0 OR relaciones_erroneas <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 016 fallida: % relaciones nuevas faltantes y % relaciones erróneas aún presentes',
            relaciones_faltantes, relaciones_erroneas;
    END IF;
END;
$$;

COMMIT;


-- ===== 017_auditoria_calidad_y_popularidad_79.sql =====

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


-- ===== 018_auditoria_calidad_y_popularidad_78.sql =====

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


-- ===== 019_auditoria_calidad_y_popularidad_77.sql =====

-- ============================================================
-- 019_auditoria_calidad_y_popularidad_77.sql
-- Revisión de perfiles con popularidad 77: clasificación correcta,
-- cobertura de atributos y eliminación de relaciones redundantes.
-- ============================================================

-- Fuentes:
-- Emiliano Zapata nació en México; fue general y dirigente agrario:
-- https://www.gob.mx/defensa/documentos/8-de-agosto-de-1879-natalicio-del-general-emiliano-zapata
-- https://www.gob.mx/segob/articulos/celebracion-del-139-aniversario-del-natalicio-de-emiliano-zapata
-- Gilberto Santa Rosa nació en Puerto Rico y ganó un Grammy:
-- https://gilbertosantarosa.com/biography/
-- https://www.grammy.com/artists/gilberto-santa-rosa/6773/
-- Juan Luis Guerra ha ganado tres Grammy:
-- https://www.grammy.com/artists/juan-luis-guerra/10737/
-- Juanes fue miembro de Ekhymosis y ganó Grammy:
-- https://www.grammy.com/artists/juanes/9195/
-- Rubén Blades nació en Panamá y ganó premios Grammy:
-- https://www.rubenblades.com/biografia/
-- https://www.grammy.com/artists/ruben-blades/904/
-- La familia Addams: perfiles de Morticia y Gomez:
-- https://www.netflix.com/tudum/articles/wednesday-character-cast-guide-season-1
-- Disney identifica al Gato de Cheshire como personaje de Alicia:
-- https://movies.disney.com/alice-in-wonderland-1951
-- Steam, en la descripción oficial del juego de Scott Cawthon, define a
-- Freddy y sus compañeros como robots animatrónicos:
-- https://store.steampowered.com/app/319510/Five_Nights_at_Freddys/
-- Disney identifica a Shere Khan como tigre y a Mowgli como humano:
-- https://movies.disney.com/the-jungle-book-1967
-- Disney describe a Tigger como tigre:
-- https://characters.disney.com/winnie-the-pooh/tigger

BEGIN;

-- Emiliano Zapata no era de origen estadounidense: fue mexicano.
DELETE FROM entidad_atributo
WHERE (atributo_id, entidad_id) IN (
    (109, 3538)
);

-- El país de nacimiento ya determina la región de nacimiento en estos casos.
DELETE FROM entidad_atributo
WHERE (atributo_id, entidad_id) IN (
    (3628, 286), -- Gilberto Santa Rosa: ya consta Puerto Rico
    (3628, 289), -- Héctor Lavoe: ya consta Puerto Rico
    (3628, 308)  -- Rubén Blades: ya consta Panamá
);

-- La clasificación de género musical más específica ya está presente.
DELETE FROM entidad_atributo
WHERE (atributo_id, entidad_id) IN (
    (3293, 296)  -- Manuel Turizo: ya consta reguetón
);

-- Cobertura y atributos faltantes:
INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    (4, 275),    -- Christopher Robin: humano
    (4, 278),    -- Eddie Munson: humano
    (5, 279),    -- Gato de Cheshire: animal
    (1527, 279), -- Gato de Cheshire: animal antropomórfico
    (9, 272),    -- Bonnie: animatrónico/robot
    (9, 274),    -- Chica: animatrónico/robot
    (9, 281),    -- Foxy: animatrónico/robot
    (9, 282),    -- Freddy Fazbear: animatrónico/robot
    (9, 312),    -- Springtrap: animatrónico/robot
    (5, 272),    -- Bonnie: personaje basado en conejo
    (5, 274),    -- Chica: personaje basado en ave
    (5, 281),    -- Foxy: personaje basado en zorro
    (5, 282),    -- Freddy Fazbear: personaje basado en oso
    (5, 312),    -- Springtrap: personaje basado en conejo
    (1527, 272),-- Bonnie: diseño animal antropomórfico
    (1527, 274),-- Chica: diseño animal antropomórfico
    (1527, 281),-- Foxy: diseño animal antropomórfico
    (1527, 282),-- Freddy Fazbear: diseño animal antropomórfico
    (1527, 312),-- Springtrap: diseño animal antropomórfico
    (6, 283),    -- Freddy Krueger: entidad sobrenatural
    (4, 285),    -- Geppetto: humano
    (3259, 285), -- Geppetto: figura paterna de Pinocho
    (4, 287),    -- Hannibal Lecter: humano
    (4, 288),    -- Homero Addams: humano
    (4, 295),    -- Reina de Corazones: humana
    (4, 298),    -- Megara: humana
    (4, 299),    -- Merlina Addams: humana
    (4, 300),    -- Michael Corleone: humano
    (4, 301),    -- Morticia Addams: humana
    (4, 302),    -- Mowgli: humano
    (4, 303),    -- Norman Bates: humano
    (4, 314),    -- Tío Lucas: humano
    (4, 316),    -- William Afton: humano
    (5, 311),    -- Shere Khan: tigre
    (1527, 311), -- Shere Khan: animal antropomórfico
    (5, 313),    -- Tigger: tigre
    (1527, 313), -- Tigger: animal antropomórfico
    (1527, 318), -- Winnie the Pooh: animal antropomórfico
    (3465, 286), -- Gilberto Santa Rosa: ganador de un Grammy
    (3465, 293), -- Juan Luis Guerra: ganador de un Grammy
    (3465, 294), -- Juanes: ganador de un Grammy
    (3284, 294), -- Juanes: miembro de Ekhymosis
    (3465, 308), -- Rubén Blades: ganador de un Grammy
    (43, 3538),  -- Emiliano Zapata: general / militar
    (39, 3538),  -- Emiliano Zapata: líder revolucionario
    (34, 3538)   -- Emiliano Zapata: reconocido como héroe nacional
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

-- Winnie the Pooh ya estaba clasificado como animal, solo faltaba
-- explicitar su carácter antropomórfico. Tigger ya está clasificado
-- como animal en el catálogo original; se refuerza su rasgo humanoide.

DO $$
DECLARE
    relaciones_faltantes INTEGER;
    relaciones_indebidas INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (4, 275), (4, 278), (5, 279), (1527, 279),
        (9, 272), (9, 274), (9, 281), (9, 282), (9, 312),
        (5, 272), (5, 274), (5, 281), (5, 282), (5, 312),
        (1527, 272), (1527, 274), (1527, 281), (1527, 282), (1527, 312),
        (6, 283), (4, 285), (3259, 285), (4, 287), (4, 288),
        (4, 295), (4, 298), (4, 299), (4, 300), (4, 301),
        (4, 302), (4, 303), (4, 314), (4, 316),
        (5, 311), (1527, 311), (5, 313), (1527, 313), (1527, 318),
        (3465, 286), (3465, 293), (3465, 294), (3284, 294),
        (3465, 308), (43, 3538), (39, 3538), (34, 3538)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1 FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    SELECT COUNT(*)
    INTO relaciones_indebidas
    FROM (VALUES
        (109, 3538),
        (3628, 286),
        (3628, 289),
        (3628, 308),
        (3293, 296)
    ) AS retiradas(atributo_id, entidad_id)
    WHERE EXISTS (
        SELECT 1 FROM entidad_atributo ea
        WHERE ea.atributo_id = retiradas.atributo_id
          AND ea.entidad_id = retiradas.entidad_id
    );

    IF relaciones_faltantes <> 0 OR relaciones_indebidas <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 019 fallida: % relaciones nuevas faltantes y % relaciones retiradas aún presentes',
            relaciones_faltantes, relaciones_indebidas;
    END IF;
END;
$$;

COMMIT;


-- ===== 020_auditoria_calidad_y_popularidad_76.sql =====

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
