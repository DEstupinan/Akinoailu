-- ============================================================
-- 009_enriquecimiento_catalogo.sql
-- Auditorías de calidad y cobertura del catálogo.
-- Los bloques se conservan en el orden de su revisión histórica.
-- Los niveles de prioridad originales ya no son campos del esquema.
-- ============================================================

-- ===== Bloque histórico de origen: 013_enriquecimiento_popularidad_90_76.sql =====

-- ===== 013_enriquecimiento_prioridad histórica_90_89.sql =====

-- ============================================================
-- 013_enriquecimiento_prioridad histórica_90_89.sql
-- Segunda auditoría focalizada de omisiones en personajes populares.
--
-- Solo se agregan relaciones afirmativas respaldadas por fuentes.
-- Se reutilizan atributos existentes; no se modifica el esquema.
-- ============================================================

-- Diego Maradona (prioridad histórica 97): además de futbolista, fue entrenador.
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
            'Faltan % relaciones del enriquecimiento de prioridad histórica 90-89',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;


-- ===== 014_enriquecimiento_prioridad histórica_88_85.sql =====

-- ============================================================
-- 014_enriquecimiento_prioridad histórica_88_85.sql
-- Auditoría de cobertura para personajes con prioridad histórica 88-85.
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
            'Faltan % relaciones del enriquecimiento de prioridad histórica 88-85',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;


-- ===== 015_enriquecimiento_prioridad histórica_84_80.sql =====

-- ============================================================
-- 015_enriquecimiento_prioridad histórica_84_80.sql
-- Cuarta auditoría de omisiones, prioridad histórica 84-80.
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
            'Faltan % relaciones del enriquecimiento de prioridad histórica 84-80',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;


-- ===== 016_auditoria_calidad_y_prioridad histórica_79.sql =====

-- ============================================================
-- 016_auditoria_calidad_y_prioridad histórica_79.sql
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


-- ===== 017_auditoria_calidad_y_prioridad histórica_79.sql =====

-- ============================================================
-- 017_auditoria_calidad_y_prioridad histórica_79.sql
-- Depuración y enriquecimiento de personajes con prioridad histórica 79.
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


-- ===== 018_auditoria_calidad_y_prioridad histórica_78.sql =====

-- ============================================================
-- 018_auditoria_calidad_y_prioridad histórica_78.sql
-- Revisión de perfiles con prioridad histórica 78: errores, solapamientos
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


-- ===== 019_auditoria_calidad_y_prioridad histórica_77.sql =====

-- ============================================================
-- 019_auditoria_calidad_y_prioridad histórica_77.sql
-- Revisión de perfiles con prioridad histórica 77: clasificación correcta,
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


-- ===== 020_auditoria_calidad_y_prioridad histórica_76.sql =====

-- ============================================================
-- 020_auditoria_calidad_y_prioridad histórica_76.sql
-- Auditoría de perfiles con prioridad histórica 76: errores de identidad,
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

-- ===== Bloque histórico de origen: 014_enriquecimiento_popularidad_75_68.sql =====

-- ===== 021_auditoria_redundancias_prioridad histórica_75.sql =====

-- ============================================================
-- 021_auditoria_redundancias_prioridad histórica_75.sql
-- Depuración de redundancias temporales y geográficas en perfiles 75.
-- ============================================================

-- Fuentes:
-- Cleopatra nació en Alejandría, Egipto, antes de Cristo:
-- https://www.britannica.com/biography/Cleopatra-queen-of-Egypt
-- Isaac Newton nació en Inglaterra en el siglo XVII:
-- https://www.britannica.com/biography/Isaac-Newton
-- Julio César nació en Roma antes de Cristo:
-- https://www.britannica.com/biography/Julius-Caesar-Roman-ruler
-- Beethoven nació en Bonn, Alemania:
-- https://www.britannica.com/biography/Ludwig-van-Beethoven
-- Mozart nació en Salzburgo, Austria:
-- https://www.britannica.com/biography/Wolfgang-Amadeus-Mozart
-- Los perfiles de Aitana, Bisbal, DjMariio, Serrat, Sabina, Perales,
-- Bellingham, Alborán, Pedri, Raphael y Tom Holland ya tienen país
-- de nacimiento europeo, por lo que se retira la región continente.

BEGIN;

-- Un país de nacimiento concreto hace redundante la pregunta
-- genérica "¿Nació en Europa?" en estos perfiles.
DELETE FROM entidad_atributo
WHERE (atributo_id, entidad_id) IN (
    (3625, 380), -- Aitana: España
    (3625, 395), -- Benedict Cumberbatch: Reino Unido
    (3625, 410), -- David Bisbal: España
    (3625, 413), -- DjMariio: España
    (3625, 430), -- Isaac Newton: Reino Unido
    (3625, 435), -- Joan Manuel Serrat: España
    (3625, 436), -- Joaquín Sabina: España
    (3625, 438), -- José Luis Perales: España
    (3625, 439), -- Jude Bellingham: Reino Unido
    (3625, 440), -- Julio César: Italia
    (3625, 445), -- Beethoven: Alemania
    (3625, 459), -- Pablo Alborán: España
    (3625, 461), -- Pedri: España
    (3625, 465), -- Raphael: España
    (3625, 483), -- TheGrefg: España
    (3625, 486), -- Tom Holland: Reino Unido
    (3625, 490)  -- Mozart: Austria
);

-- Las preguntas "antes de 1900" y "antes de 1800" se solapan
-- completamente con un siglo específico o con "antes de Cristo".
DELETE FROM entidad_atributo
WHERE (atributo_id, entidad_id) IN (
    (2162, 403), -- Cleopatra: antes de Cristo
    (3295, 403), -- Cleopatra: antes de Cristo
    (2162, 430), -- Newton: siglo XVII
    (3295, 430), -- Newton: siglo XVII
    (2162, 440), -- Julio César: antes de Cristo
    (3295, 440), -- Julio César: antes de Cristo
    (2162, 445), -- Beethoven: siglo XVIII
    (3295, 445), -- Beethoven: siglo XVIII
    (2162, 490), -- Mozart: siglo XVIII
    (3295, 490)  -- Mozart: siglo XVIII
);

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    (3296, 403), -- Cleopatra: nació antes de Cristo
    (3627, 403), -- Cleopatra: nació en África
    (3296, 440)  -- Julio César: nació antes de Cristo
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
    relaciones_indebidas INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (3296, 403),
        (3627, 403),
        (3296, 440)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1 FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    SELECT COUNT(*)
    INTO relaciones_indebidas
    FROM (VALUES
        (3625, 380), (3625, 395), (3625, 410), (3625, 413),
        (3625, 430), (3625, 435), (3625, 436), (3625, 438),
        (3625, 439), (3625, 440), (3625, 445), (3625, 459),
        (3625, 461), (3625, 465), (3625, 483), (3625, 486),
        (3625, 490),
        (2162, 403), (3295, 403),
        (2162, 430), (3295, 430),
        (2162, 440), (3295, 440),
        (2162, 445), (3295, 445),
        (2162, 490), (3295, 490)
    ) AS retiradas(atributo_id, entidad_id)
    WHERE EXISTS (
        SELECT 1 FROM entidad_atributo ea
        WHERE ea.atributo_id = retiradas.atributo_id
          AND ea.entidad_id = retiradas.entidad_id
    );

    IF relaciones_faltantes <> 0 OR relaciones_indebidas <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 021 fallida: % relaciones nuevas faltantes y % relaciones redundantes aún presentes',
            relaciones_faltantes, relaciones_indebidas;
    END IF;
END;
$$;

COMMIT;


-- ===== 022_auditoria_calidad_y_prioridad histórica_74.sql =====

-- ============================================================
-- 022_auditoria_calidad_y_prioridad histórica_74.sql
-- Corrección de redundancias y cobertura de perfiles con prioridad histórica 74.
-- ============================================================

-- Fuentes:
-- Joe Gardner es profesor de música y pianista de jazz:
-- https://www.pixar.com/soul
-- Reed Richards es científico brillante y líder de los Fantastic Four:
-- https://www.marvel.com/characters/Mister-fantastic
-- Falco Lombardi es un ave antropomórfica y piloto de combate:
-- https://play.nintendo.com/themes/friends/star-fox-falco-lombardi/
-- Sly Cooper es un ladrón y mapache antropomórfico:
-- https://store.playstation.com/en-us/concept/10010296
-- Frozone puede crear hielo:
-- https://www.pixar.com/the-incredibles
-- Henry VIII nació en el siglo XV; Plato nació antes de Cristo:
-- https://www.britannica.com/biography/Henry-VIII-king-of-England
-- https://www.britannica.com/biography/Plato
-- La biografía oficial de Mohamed Salah confirma su trayectoria en Egipto:
-- https://www.liverpoolfc.com/team/mens/player/mohamed-salah

BEGIN;

-- La región continental se deduce del país de nacimiento concreto.
DELETE FROM entidad_atributo
WHERE (atributo_id, entidad_id) IN (
    (3625, 502), -- C. Tangana: España
    (3625, 505), -- Christian Bale: Reino Unido
    (3625, 507), -- Cole Palmer: Reino Unido
    (3625, 519), -- Estopa: España
    (3625, 528), -- Harry Kane: Reino Unido
    (3625, 530), -- Henry Cavill: Reino Unido
    (3625, 549), -- Melendi: España
    (3625, 551), -- Mikecrack: España
    (3625, 555), -- Mónica Naranjo: España
    (3625, 559), -- Ousmane Dembélé: Francia
    (3625, 568), -- Rodri: España
    (3625, 577), -- Tom Hiddleston: Reino Unido
    (3625, 581), -- Willyrex: España
    (3626, 571), -- Son Heung-min: Corea del Sur
    (3628, 521)  -- Fernanfloo: El Salvador
);

-- Se conserva la clasificación temporal más precisa (siglo o antes de Cristo).
DELETE FROM entidad_atributo
WHERE (atributo_id, entidad_id) IN (
    (3294, 531), -- Enrique VIII: siglo XV
    (2162, 531), -- Enrique VIII: siglo XV
    (3295, 531), -- Enrique VIII: siglo XV
    (3294, 562), -- Platón: antes de Cristo
    (2162, 562), -- Platón: antes de Cristo
    (3295, 562), -- Platón: antes de Cristo
    (2162, 2820),-- Trotsky: siglo XIX
    (2162, 2945),-- Diego Rivera: siglo XIX
    (2162, 3433) -- Pancho Villa: siglo XIX
);

-- Pancho Villa fue mexicano, no de origen estadounidense.
DELETE FROM entidad_atributo
WHERE (atributo_id, entidad_id) IN (
    (109, 3433)
);

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    (3627, 552), -- Mohamed Salah: nació en África (Egipto)
    (4, 503),    -- Capitán Falcon: humano
    (4, 509),    -- Denji: humano, aunque híbrido con demonio
    (36, 509),   -- Denji: posee poderes sobrenaturales
    (3404, 509), -- Denji: se transforma en Chainsaw Man
    (4, 510),    -- Derek Shepherd: humano
    (73, 510),   -- Derek Shepherd: médico/cirujano
    (4, 516),    -- Edna Moda: humana
    (4, 518),    -- Ellen Ripley: humana
    (5, 520),    -- Falco Lombardi: ave
    (1527, 520), -- Falco Lombardi: animal antropomórfico
    (4, 523),    -- Frozone: humano
    (36, 523),   -- Frozone: superpoderes de hielo
    (4, 533),    -- James Wilson: humano
    (73, 533),   -- James Wilson: médico oncólogo
    (4, 535),    -- Joe Gardner: humano
    (57, 535),   -- Joe Gardner: músico/pianista
    (74, 535),   -- Joe Gardner: profesor
    (4, 544),    -- Maki Zenin: humana
    (3248, 544), -- Maki Zenin: combate cuerpo a cuerpo
    (4, 545),    -- Marth: humano
    (40, 545),   -- Marth: príncipe
    (3454, 545), -- Marth: utiliza espada
    (1527, 569), -- Sly Cooper: mapache antropomórfico
    (3247, 569), -- Sly Cooper: ladrón
    (4, 570),    -- Soldado del Invierno: humano
    (36, 570),   -- Soldado del Invierno: capacidades sobrehumanas
    (4, 572),    -- Suguru Geto: humano
    (36, 572),   -- Suguru Geto: poderes sobrenaturales
    (4, 573),    -- Síndrome: humano
    (45, 573),   -- Síndrome: inventor de tecnología
    (3244, 573), -- Síndrome: genio
    (4, 578),    -- Tony Soprano: humano
    (4, 566),    -- Reed Richards: humano
    (44, 566),   -- Reed Richards: científico
    (45, 566),   -- Reed Richards: inventor
    (3244, 566), -- Reed Richards: genio
    (36, 566)    -- Reed Richards: superpoderes
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
    relaciones_indebidas INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (3627, 552), (4, 503), (4, 509), (36, 509), (3404, 509),
        (4, 510), (73, 510), (4, 516), (4, 518), (5, 520),
        (1527, 520), (4, 523), (36, 523), (4, 533), (73, 533),
        (4, 535), (57, 535), (74, 535), (4, 544), (3248, 544),
        (4, 545), (40, 545), (3454, 545), (1527, 569), (3247, 569),
        (4, 570), (36, 570), (4, 572), (36, 572), (4, 573),
        (45, 573), (3244, 573), (4, 578), (4, 566), (44, 566),
        (45, 566), (3244, 566), (36, 566)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1 FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    SELECT COUNT(*)
    INTO relaciones_indebidas
    FROM (VALUES
        (3625, 502), (3625, 505), (3625, 507), (3625, 519),
        (3625, 528), (3625, 530), (3625, 549), (3625, 551),
        (3625, 555), (3625, 559), (3625, 568), (3625, 577),
        (3625, 581), (3626, 571), (3628, 521),
        (3294, 531), (2162, 531), (3295, 531),
        (3294, 562), (2162, 562), (3295, 562),
        (2162, 2820), (2162, 2945), (2162, 3433),
        (109, 3433)
    ) AS retiradas(atributo_id, entidad_id)
    WHERE EXISTS (
        SELECT 1 FROM entidad_atributo ea
        WHERE ea.atributo_id = retiradas.atributo_id
          AND ea.entidad_id = retiradas.entidad_id
    );

    IF relaciones_faltantes <> 0 OR relaciones_indebidas <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 022 fallida: % relaciones nuevas faltantes y % relaciones retiradas aún presentes',
            relaciones_faltantes, relaciones_indebidas;
    END IF;
END;
$$;

COMMIT;


-- ===== 023_auditoria_calidad_y_prioridad histórica_73.sql =====

-- ============================================================
-- 023_auditoria_calidad_y_prioridad histórica_73.sql
-- Corrección de redundancias y cobertura de personajes con prioridad histórica 73.
-- ============================================================

-- Fuentes:
-- Anya es una niña con telepatía; Loid es espía; Yor es asesina:
-- https://spy-family.net/tvseries/
-- https://spy-family.net/tvseries/index.php/jf2026/jf2026/special/special12.php
-- Joe Gardner es profesor de música y pianista de jazz:
-- https://www.pixar.com/soul
-- Reed Richards es un genio científico:
-- https://www.marvel.com/characters/Mister-fantastic
-- Falco Lombardi es un ave antropomórfica y piloto:
-- https://play.nintendo.com/themes/friends/star-fox-falco-lombardi/
-- Sly Cooper es un ladrón:
-- https://store.playstation.com/en-us/concept/10010296
-- Frozone controla el hielo:
-- https://www.pixar.com/the-incredibles
-- Lautaro Martínez nació en Bahía Blanca, Argentina:
-- https://www.inter.it/en/news/lautaro-martinez-birthday-2026
-- Carlos Rivera nació en Huamantla, México:
-- https://carlosrivera.com.mx/bio/
-- Joan Sebastian nació en Juliantla, México y fue compositor:
-- https://joansebastianoficial.com/biografia/
-- Marco Antonio Solís nació en México:
-- https://projects.latimes.com/hollywood/star-walk/marco-antonio-solis/

BEGIN;

-- País/región de nacimiento: mantener el dato específico y evitar
-- preguntas de continente o región que repiten el mismo hecho.
DELETE FROM entidad_atributo
WHERE (atributo_id, entidad_id) IN (
    (3625, 606), -- Florence Pugh: Reino Unido
    (3625, 644)  -- Robert Pattinson: Reino Unido
);

-- Pochita es un demonio/diablo con forma de perro motosierra, no un animal.
DELETE FROM entidad_atributo
WHERE (atributo_id, entidad_id) IN (
    (5, 641)
);

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    (4, 586),    -- Antorcha Humana: humano
    (4, 587),    -- Anya Forger: humana
    (14, 587),   -- Anya: menor
    (36, 587),   -- Anya: superpoderes
    (3418, 587), -- Anya: telepatía/poderes mentales
    (5, 591),    -- Birdo: personaje basado en animal
    (1527, 591), -- Birdo: animal antropomórfico
    (6, 593),    -- Boo (Mario): ser sobrenatural
    (1875, 594), -- Carlos Rivera: nació en México
    (61, 594),   -- Carlos Rivera: actor
    (4, 602),    -- Don Draper: humano
    (4, 603),    -- El Profesor: humano
    (3244, 603), -- El Profesor: genio
    (39, 603),   -- El Profesor: líder del atraco
    (1876, 584), -- Alexis Mac Allister: nació en Argentina
    (1876, 604), -- Enzo Fernández: nació en Argentina
    (1876, 621), -- Julián Álvarez: nació en Argentina
    (1876, 637), -- Paulo Dybala: nació en Argentina
    (1876, 645), -- Rodrigo De Paul: nació en Argentina
    (4, 614),    -- Gru: humano
    (45, 614),   -- Gru: inventor
    (3244, 614), -- Gru: genio
    (1527, 615), -- Isabelle: animal antropomórfico
    (1875, 526), -- Gloria Trevi: nació en México
    (1875, 620), -- Joan Sebastian: nació en México
    (59, 620),   -- Joan Sebastian: compositor
    (61, 620),   -- Joan Sebastian: actor
    (2220, 620), -- Joan Sebastian: productor
    (1875, 632), -- Marco Antonio Solís: nació en México
    (1875, 642), -- Reik: nació en México
    (1860, 639), -- Pepe Aguilar: nació en Estados Unidos
    (4, 629),    -- Loid Forger: humano
    (3258, 629), -- Loid Forger: espía
    (6, 630),    -- Makima: ser sobrenatural
    (32, 630),   -- Makima: antagonista
    (33, 630),   -- Makima: villana
    (3450, 635), -- Neytiri: utiliza arco
    (3248, 635), -- Neytiri: combate cuerpo a cuerpo
    (1527, 650), -- Skipper: animal antropomórfico
    (1527, 657), -- Tom Nook: animal antropomórfico
    (4, 658),    -- Yor Forger: humana
    (3219, 658), -- Yor: asesina entrenada
    (3248, 658), -- Yor: combate cuerpo a cuerpo
    (4, 654),    -- Thomas Shelby: humano
    (13, 654),   -- Thomas Shelby: adulto
    (39, 654),   -- Thomas Shelby: líder
    (43, 654),   -- Thomas Shelby: veterano militar
    (31, 654),   -- Thomas Shelby: protagonista
    (3248, 608), -- Furiosa: combate cuerpo a cuerpo
    (3452, 608), -- Furiosa: utiliza armas de fuego
    (4, 601),    -- Doctor Doom: humano
    (39, 601),   -- Doctor Doom: líder
    (40, 601),   -- Doctor Doom: gobernante de Latveria
    (37, 601)    -- Doctor Doom: utiliza magia
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
    relaciones_indebidas INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (4, 586), (4, 587), (14, 587), (36, 587), (3418, 587),
        (5, 591), (1527, 591), (6, 593), (1875, 594), (61, 594),
        (4, 602), (4, 603), (3244, 603), (39, 603),
        (1876, 584), (1876, 604), (1876, 621), (1876, 637), (1876, 645),
        (4, 614), (45, 614), (3244, 614), (1527, 615),
        (1875, 526), (1875, 620), (59, 620), (61, 620), (2220, 620),
        (1875, 632), (1875, 642), (1860, 639),
        (4, 629), (3258, 629), (6, 630), (32, 630), (33, 630),
        (3450, 635), (3248, 635), (1527, 650), (1527, 657),
        (4, 658), (3219, 658), (3248, 658),
        (4, 654), (13, 654), (39, 654), (43, 654), (31, 654),
        (3248, 608), (3452, 608),
        (4, 601), (39, 601), (40, 601), (37, 601)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1 FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    SELECT COUNT(*)
    INTO relaciones_indebidas
    FROM (VALUES
        (3625, 606),
        (3625, 644),
        (5, 641)
    ) AS retiradas(atributo_id, entidad_id)
    WHERE EXISTS (
        SELECT 1 FROM entidad_atributo ea
        WHERE ea.atributo_id = retiradas.atributo_id
          AND ea.entidad_id = retiradas.entidad_id
    );

    IF relaciones_faltantes <> 0 OR relaciones_indebidas <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 023 fallida: % relaciones nuevas faltantes y % relaciones retiradas aún presentes',
            relaciones_faltantes, relaciones_indebidas;
    END IF;
END;
$$;

COMMIT;


-- ===== 024_auditoria_calidad_y_prioridad histórica_72.sql =====

-- ============================================================
-- 024_auditoria_calidad_y_prioridad histórica_72.sql
-- Auditoría de calidad y cobertura para perfiles de prioridad histórica 72.
-- ============================================================

-- Fuentes:
-- Fito Páez nació en Rosario, Argentina:
-- https://www.fitopaezoficial.com/bio/
-- https://www.rosario.tur.ar/donde-ir/atractivos-particulares/casa-natal-fito
-- Gustavo Cerati nació en Buenos Aires, Argentina:
-- https://www.argentina.gob.ar/node/392490
-- Ryan Gosling nació en London, Ontario, Canadá:
-- https://www.biography.com/actors/ryan-gosling
-- Sadie Sink nació en Brenham, Texas, Estados Unidos:
-- https://www.imdb.com/name/nm5584750/bio/
-- Las especies antropomórficas de Sonic son personajes animales con
-- comportamiento humano; los perfiles oficiales de Nintendo/SEGA:
-- https://sonic.sega.jp/SonicChannel/character/
-- https://www.nintendo.com/us/character/
-- Rocky Balboa es boxeador:
-- https://www.mgm.com/movies/rocky

BEGIN;

-- El país concreto ya identifica la región de nacimiento.
DELETE FROM entidad_atributo
WHERE (atributo_id, entidad_id) IN (
    (3625, 663), -- Adele: Reino Unido
    (3625, 731), -- Millie Bobby Brown: Reino Unido
    (3625, 739), -- Paul McCartney: Reino Unido
    (3625, 747), -- Robert Lewandowski: Polonia
    (3625, 775), -- Zlatan Ibrahimović: Suecia
    (3628, 700), -- Franco de Vita: Venezuela
    (3628, 714), -- JuanSGuarnizo: Colombia
    (3628, 738), -- Pablo Escobar: Colombia
    (3627, 735)  -- Nelson Mandela: Sudáfrica
);

-- Datos no pertinentes o clasificaciones incorrectas.
DELETE FROM entidad_atributo
WHERE (atributo_id, entidad_id) IN (
    (37, 662),  -- Aang domina control elemental, no magia de hechicería
    (65, 763)   -- Steve Jobs fue diseñador industrial, no artista visual
);

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    (1876, 699), -- Fito Páez: nació en Argentina
    (1876, 704), -- Gustavo Cerati: nació en Argentina
    (1868, 752), -- Ryan Gosling: nació en Canadá
    (1860, 754), -- Sadie Sink: nació en Estados Unidos
    (4, 664),    -- Agnes: humana
    (14, 664),   -- Agnes: menor
    (4, 670),    -- Armando Mendoza: humano
    (4, 673),    -- Asta: humano
    (4, 677),    -- Bestia: humano mutante
    (4, 678),    -- Betty la Fea: humana
    (4, 690),    -- Coloso: humano mutante
    (4, 701),    -- Gambito: humano mutante
    (4, 708),    -- Jack Dawson: humano
    (4, 721),    -- Lucy Heartfilia: humana
    (4, 724),    -- Magik: humana mutante
    (4, 730),    -- Miles Morales: humano
    (4, 734),    -- Natsu Dragneel: humano
    (4, 741),    -- Príncipe Encantador: humano
    (4, 749),    -- Rogue: humana mutante
    (4, 750),    -- Rondador Nocturno: humano mutante
    (4, 769),    -- Vector: humano
    (4, 771),    -- Violet Evergarden: humana
    (1527, 679), -- Big the Cat: gato antropomórfico
    (1527, 681), -- Blaze the Cat: gata antropomórfica
    (1527, 692), -- Cream the Rabbit: coneja antropomórfica
    (1527, 717), -- Kitty Patitas Suaves: gata antropomórfica
    (1527, 761), -- Silver the Hedgehog: erizo antropomórfico
    (5, 682),    -- Bowser Jr.: personaje basado en tortuga/reptil
    (1527, 682), -- Bowser Jr.: koopa antropomórfico
    (9, 728),    -- Metal Sonic: robot
    (2218, 748)  -- Rocky Balboa: boxeador
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
    relaciones_indebidas INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (1876, 699), (1876, 704), (1868, 752), (1860, 754),
        (4, 664), (14, 664), (4, 670), (4, 673), (4, 677),
        (4, 678), (4, 690), (4, 701), (4, 708), (4, 721),
        (4, 724), (4, 730), (4, 734), (4, 741), (4, 749),
        (4, 750), (4, 769), (4, 771),
        (1527, 679), (1527, 681), (1527, 692), (1527, 717),
        (1527, 761), (5, 682), (1527, 682), (9, 728), (2218, 748)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1 FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    SELECT COUNT(*)
    INTO relaciones_indebidas
    FROM (VALUES
        (3625, 663), (3625, 731), (3625, 739), (3625, 747),
        (3625, 775), (3628, 700), (3628, 714), (3628, 738),
        (3627, 735), (37, 662), (65, 763)
    ) AS retiradas(atributo_id, entidad_id)
    WHERE EXISTS (
        SELECT 1 FROM entidad_atributo ea
        WHERE ea.atributo_id = retiradas.atributo_id
          AND ea.entidad_id = retiradas.entidad_id
    );

    IF relaciones_faltantes <> 0 OR relaciones_indebidas <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 024 fallida: % relaciones nuevas faltantes y % relaciones retiradas aún presentes',
            relaciones_faltantes, relaciones_indebidas;
    END IF;
END;
$$;

COMMIT;


-- ===== 025_auditoria_calidad_y_prioridad histórica_71.sql =====

-- ============================================================
-- 025_auditoria_calidad_y_prioridad histórica_71.sql
-- Auditoría de cobertura y calidad para personajes de prioridad histórica 71.
-- Se priorizan perfiles con pocas relaciones y rasgos distintivos verificables.
-- ============================================================

-- Fuentes oficiales:
-- Happy: Exceed felino, habla y vuela mediante magia.
-- https://www.fairytail100yq.com/character/happy.html
-- Hannah Montana: adolescente, cantante pop con identidad secreta.
-- https://shows.disney.com/hannah-montana
-- Inuyasha y Kagome: medio demonio y estudiante moderna transportada al Japón antiguo.
-- https://www.viz.com/inuyasha
-- Kiyotaka Ayanokoji: protagonista y estudiante de la clase 1-D.
-- https://you-zitsu.com/character.html
-- Lizzie McGuire: protagonista de 13 años y estudiante de secundaria.
-- https://www.disneyplus.com/explore/articles/lizzie-mcguire-anniversary
-- Meliodas: protagonista, capitán de los Siete Pecados Capitales y portador de poder demoníaco.
-- https://archive.kodansha.us/2015/10/27/seven-deadly-sins-character-profiles-part-1/index.html
-- https://kodansha.us/series/the-seven-deadly-sins/volume-37/
-- Roberta Pardo: estudiante adolescente y personaje central de Rebelde.
-- https://www.caracoltv.com/rebelde/personajes
-- Zack Martin: uno de los gemelos protagonistas, de 11 años.
-- https://shows.disney.com/the-suite-life-of-zack-and-cody

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    -- Happy: gato Exceed antropomórfico, parlante y volador.
    (5, 808),
    (1527, 808),
    (3257, 808),
    (101, 808),
    (36, 808),

    -- Hannah Montana: persona humana, adolescente y protagonista con identidad secreta.
    (4, 807),
    (14, 807),
    (31, 807),
    (129, 807),

    -- Inuyasha: medio demonio, combatiente y personaje protagonista con poderes sobrenaturales.
    (6, 811),
    (36, 811),
    (38, 811),
    (31, 811),

    -- Kagome: humana, adolescente, estudiante y viajera temporal protagonista.
    (4, 820),
    (14, 820),
    (31, 820),
    (1171, 820),
    (3457, 820),

    -- Kiyotaka Ayanokoji: humano, adolescente y protagonista.
    (4, 824),
    (14, 824),
    (31, 824),

    -- Lizzie McGuire: humana, adolescente y protagonista.
    (4, 826),
    (14, 826),
    (31, 826),

    -- Meliodas: ser sobrenatural, guerrero, capitán, protagonista e inmortal.
    (6, 832),
    (36, 832),
    (38, 832),
    (31, 832),
    (3222, 832),
    (103, 832),

    -- Roberta Pardo: humana, adolescente y protagonista.
    (4, 846),
    (14, 846),
    (31, 846),

    -- Zack Martin: humano, menor y protagonista.
    (4, 862),
    (14, 862),
    (31, 862)
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (5, 808), (1527, 808), (3257, 808), (101, 808), (36, 808),
        (4, 807), (14, 807), (31, 807), (129, 807),
        (6, 811), (36, 811), (38, 811), (31, 811),
        (4, 820), (14, 820), (31, 820), (1171, 820), (3457, 820),
        (4, 824), (14, 824), (31, 824),
        (4, 826), (14, 826), (31, 826),
        (6, 832), (36, 832), (38, 832), (31, 832), (3222, 832), (103, 832),
        (4, 846), (14, 846), (31, 846),
        (4, 862), (14, 862), (31, 862)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 025 fallida: % relaciones nuevas faltantes',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;


-- ===== 026_auditoria_calidad_y_prioridad histórica_70.sql =====

-- ============================================================
-- 026_auditoria_calidad_y_prioridad histórica_70.sql
-- Auditoría de cobertura para perfiles seleccionados de prioridad histórica 70.
-- Se priorizan personajes con cinco o seis relaciones iniciales.
-- ============================================================

-- Fuentes:
-- Tori Vega es adolescente y estudiante de una escuela de artes escénicas:
-- https://www.paramountpressexpress.com/nickelodeon/shows/victorious/about/
-- Jack Skellington es el Rey Calabaza de Halloween Town:
-- https://movies.disney.com/the-nightmare-before-christmas
-- Sally es una muñeca de trapo cosida:
-- https://www.disneystore.com/characters/disney/sally/
-- Sakura Kinomoto es una estudiante de cuarto grado y Cardcaptor:
-- https://licensing.kodansha.com/title/cardcaptor-sakura/
-- https://ccsakura-official.com/core_sys/images/main/cont/special/paper/vol01.pdf
-- Josh Nichols es estudiante y uno de los dos protagonistas:
-- https://nickelodeon.fandom.com/wiki/Josh_Nichols
-- Freddie Benson es humano y adolescente:
-- https://nickelodeon.fandom.com/wiki/Freddie_Benson
-- Sam Puckett es humana, adolescente y estudiante:
-- https://nickelodeon.fandom.com/wiki/Sam_Puckett

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    -- Josh Nichols: humano, menor, estudiante y protagonista.
    (4, 928),
    (14, 928),
    (1171, 928),
    (31, 928),

    -- Freddie Benson: humano, menor, estudiante y protagonista de iCarly.
    (4, 907),
    (14, 907),
    (1171, 907),
    (31, 907),

    -- Sam Puckett: humana, menor, estudiante y protagonista.
    (4, 971),
    (14, 971),
    (1171, 971),
    (31, 971),

    -- Tori Vega: humana, adolescente, estudiante y protagonista de Victorious.
    (4, 985),
    (14, 985),
    (1171, 985),
    (31, 985),

    -- Jack Skellington: ser sobrenatural, muerto viviente y protagonista.
    (6, 924),
    (3254, 924),
    (31, 924),

    -- Sally fue creada artificialmente como muñeca de trapo.
    (3270, 969),

    -- Sakura Kinomoto: humana, menor, estudiante, protagonista y usuaria de magia.
    (4, 968),
    (14, 968),
    (1171, 968),
    (31, 968),
    (36, 968),
    (37, 968)
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (4, 928), (14, 928), (1171, 928), (31, 928),
        (4, 907), (14, 907), (1171, 907), (31, 907),
        (4, 971), (14, 971), (1171, 971), (31, 971),
        (4, 985), (14, 985), (1171, 985), (31, 985),
        (6, 924), (3254, 924), (31, 924),
        (3270, 969),
        (4, 968), (14, 968), (1171, 968), (31, 968),
        (36, 968), (37, 968)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 026 fallida: % relaciones nuevas faltantes',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;


-- ===== 027_auditoria_calidad_y_prioridad histórica_69.sql =====

-- ============================================================
-- 027_auditoria_calidad_y_prioridad histórica_69.sql
-- Auditoría de cobertura para perfiles seleccionados de prioridad histórica 69.
-- ============================================================

-- Fuentes:
-- He-Man es el defensor de Eternia, identidad heroica de Prince Adam,
-- y utiliza la Power Sword para transformarse.
-- https://creations.mattel.com/pages/explore-masters-of-the-universe
-- Jin Sakai es el protagonista samurái de Ghost of Tsushima.
-- https://www.playstation.com/es-es/games/ghost-of-tsushima/
-- Kevin McCallister tiene ocho años y debe proteger su casa.
-- https://family.20thcenturystudios.com/movies/home-alone
-- Matilda es una niña brillante, estudiante y dotada de poderes extraordinarios.
-- https://roalddahl.com/stories/matilda
-- Sakura/Shaoran: ficha editorial de Cardcaptor Sakura y su etapa escolar.
-- https://licensing.kodansha.com/title/cardcaptor-sakura/
-- https://ccsakura-official.com/core_sys/images/main/cont/special/paper/vol01.pdf

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    -- He-Man: príncipe, héroe protagonista, poder extraordinario e identidad secreta.
    (36, 1027),
    (31, 1027),
    (40, 1027),
    (129, 1027),

    -- Jin Sakai: humano y protagonista; ya consta como guerrero y usuario de espada.
    (4, 1035),
    (31, 1035),

    -- Kevin McCallister: humano; ya consta como menor y protagonista.
    (4, 1041),

    -- Matilda: humana, protagonista, estudiante, genio y con telequinesis.
    (4, 1053),
    (31, 1053),
    (1171, 1053),
    (3244, 1053),
    (36, 1053),
    (3418, 1053),

    -- Shaoran Li: humano, menor y estudiante.
    (4, 1073),
    (14, 1073),
    (1171, 1073)
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (36, 1027), (31, 1027), (40, 1027), (129, 1027),
        (4, 1035), (31, 1035),
        (4, 1041),
        (4, 1053), (31, 1053), (1171, 1053),
        (3244, 1053), (36, 1053), (3418, 1053),
        (4, 1073), (14, 1073), (1171, 1073)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 027 fallida: % relaciones nuevas faltantes',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;


-- ===== 028_auditoria_calidad_y_prioridad histórica_68.sql =====

-- ============================================================
-- 028_auditoria_calidad_y_prioridad histórica_68.sql
-- Auditoría de cobertura para perfiles seleccionados de prioridad histórica 68.
-- ============================================================

-- Fuentes oficiales:
-- Rhaenyra Targaryen es reina, heredera nombrada y jinete de dragón.
-- https://press.wbd.com/na/bio/house-dragon-s2-character-descriptions?language_content_entity=en
-- Shoyo Hinata aspira a convertirse en el mejor jugador de voleibol.
-- https://www.viz.com/haikyu
-- Zack Fair es SOLDIER de primera clase y recibe la Buster Sword.
-- https://www.square-enix.com/ffvii/es/games/rebirth/characters/zack-fair/
-- Lightning fue sargento del Cuerpo de Guardianes y combate como personaje jugable.
-- https://na.finalfantasy.com/en/titles/finalfantasy13/

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    -- Rhaenyra: humana, integrante de la realeza, líder y protagonista.
    (4, 1186),
    (40, 1186),
    (3222, 1186),
    (31, 1186),

    -- Hinata: humano, menor, estudiante, deportista y protagonista.
    (4, 1195),
    (14, 1195),
    (1171, 1195),
    (49, 1195),
    (31, 1195),

    -- Zack Fair: humano, militar, protagonista y espadachín.
    (4, 1211),
    (43, 1211),
    (31, 1211),
    (3454, 1211),

    -- Lightning: humana, militar, protagonista y usuaria de espada.
    (4, 1155),
    (43, 1155),
    (31, 1155),
    (3454, 1155)
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (4, 1186), (40, 1186), (3222, 1186), (31, 1186),
        (4, 1195), (14, 1195), (1171, 1195), (49, 1195), (31, 1195),
        (4, 1211), (43, 1211), (31, 1211), (3454, 1211),
        (4, 1155), (43, 1155), (31, 1155), (3454, 1155)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 028 fallida: % relaciones nuevas faltantes',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;

-- ===== Bloque histórico de origen: 015_enriquecimiento_popularidad_67_60.sql =====

-- ===== 029_auditoria_calidad_y_prioridad histórica_67.sql =====

-- ============================================================
-- 029_auditoria_calidad_y_prioridad histórica_67.sql
-- Auditoría de cobertura para perfiles seleccionados de prioridad histórica 67.
-- ============================================================

-- Fuentes:
-- 2B es un androide militar de combate y utiliza espada.
-- https://www.platinumgames.com/works/nier-automata
-- Bellatrix es una bruja, mortífaga y villana.
-- https://www.harrypotter.com/fact-file/characters-and-pets/bellatrix-lestrange
-- Neville es estudiante de Hogwarts, mago y combatiente.
-- https://www.harrypotter.com/fact-file/characters-and-pets/neville-longbottom
-- Newt Scamander es magizoólogo y autor, además de mago.
-- https://www.harrypotter.com/fact-file/characters-and-pets/newt-scamander
-- Professor Layton es arqueólogo, profesor y autoridad en resolución de misterios.
-- https://www.layton.jp/jouki/en-us/
-- Danny Fenton se convierte en un héroe mitad humano y mitad fantasma.
-- https://www.paramountplus.com/shows/danny-phantom/
-- Jimmy Neutron es un niño genio que inventa dispositivos.
-- https://nickelodeonuniverse.com/character/jimmy-neutron/

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    -- 2B: protagonista y combatiente con espada.
    (31, 1212),
    (3454, 1212),

    -- Bellatrix: humana, adulta, antagonista, villana y usuaria de magia.
    (4, 1215),
    (13, 1215),
    (32, 1215),
    (33, 1215),
    (37, 1215),

    -- Neville: humano, estudiante, mago y usuario de la espada de Gryffindor.
    (4, 1275),
    (1171, 1275),
    (37, 1275),
    (3454, 1275),

    -- Newt: humano, adulto y protagonista; ya consta como mago.
    (4, 1276),
    (13, 1276),
    (31, 1276),

    -- Layton: humano, adulto y genio; ya consta como protagonista e investigador.
    (4, 1282),
    (13, 1282),
    (3244, 1282),

    -- Danny Phantom: ser sobrenatural, menor, protagonista, poderoso y volador.
    (6, 1228),
    (14, 1228),
    (31, 1228),
    (36, 1228),
    (101, 1228),

    -- Jimmy Neutron: humano, menor, estudiante, protagonista, inventor y genio.
    (4, 1249),
    (14, 1249),
    (1171, 1249),
    (31, 1249),
    (45, 1249),
    (3244, 1249)
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (31, 1212), (3454, 1212),
        (4, 1215), (13, 1215), (32, 1215), (33, 1215), (37, 1215),
        (4, 1275), (1171, 1275), (37, 1275), (3454, 1275),
        (4, 1276), (13, 1276), (31, 1276),
        (4, 1282), (13, 1282), (3244, 1282),
        (6, 1228), (14, 1228), (31, 1228), (36, 1228), (101, 1228),
        (4, 1249), (14, 1249), (1171, 1249), (31, 1249), (45, 1249), (3244, 1249)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 029 fallida: % relaciones nuevas faltantes',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;


-- ===== 030_auditoria_calidad_y_prioridad histórica_66.sql =====

-- ============================================================
-- 030_auditoria_calidad_y_prioridad histórica_66.sql
-- Auditoría de cobertura para perfiles seleccionados de prioridad histórica 66.
-- ============================================================

-- Fuentes:
-- Buffy es una adolescente que asume el papel de Cazavampiros.
-- https://www.itv.com/presscentre/sites/default/files/2025-03/April-June%20Brochure%202025%20%288%29.pdf
-- CatDog son hermanos siameses, uno gato y otro perro.
-- https://www.paramountplus.com/shows/catdog/
-- E. Honda es luchador profesional de sumo.
-- https://game.capcom.com/cfn/sfv/column-130313?lang=en
-- Juri es agente de S.I.N. y luchadora de Street Fighter.
-- https://news.capcomusa.com/lets/browse/juri-joins-the-street-fighter-v-roster
-- Tate McRae es cantante, compositora y bailarina; nació en Calgary.
-- https://www.sonymusic.co.uk/artist/tate-mcrae/
-- https://www.allmusic.com/artist/tate-mcrae-mn0003902427
-- Zangief es luchador profesional y atleta de combate.
-- https://static.capcom.com/streetfighter/manuals/SFIV_TM_SE_02252009_SML.pdf

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    -- Buffy: humana, adolescente, con poderes sobrenaturales y entrenada para combatir.
    (4, 1318),
    (14, 1318),
    (36, 1318),
    (38, 1318),

    -- CatDog: animal antropomórfico y parlante.
    (1527, 1323),
    (3257, 1323),

    -- E. Honda: humano, adulto y deportista de sumo.
    (4, 1335),
    (13, 1335),
    (49, 1335),

    -- Juri: humana y adulta; ya consta como luchadora y villana.
    (4, 1365),
    (13, 1365),

    -- Tate McRae: compositora, bailarina y nacida en Canadá.
    (59, 1411),
    (60, 1411),
    (1868, 1411),

    -- Zangief: humano y adulto; ya consta como deportista y luchador.
    (4, 1426),
    (13, 1426)
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (4, 1318), (14, 1318), (36, 1318), (38, 1318),
        (1527, 1323), (3257, 1323),
        (4, 1335), (13, 1335), (49, 1335),
        (4, 1365), (13, 1365),
        (59, 1411), (60, 1411), (1868, 1411),
        (4, 1426), (13, 1426)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 030 fallida: % relaciones nuevas faltantes',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;


-- ===== 031_auditoria_calidad_y_prioridad histórica_65.sql =====

-- ============================================================
-- 031_auditoria_calidad_y_prioridad histórica_65.sql
-- Auditoría de cobertura para perfiles seleccionados de prioridad histórica 65.
-- ============================================================

-- Fuentes:
-- Jax es un militar con brazos cibernéticos; Sonya es oficial de Fuerzas Especiales.
-- https://www.mortalkombatwarehouse.com/mkx/jax/
-- https://mk30.mortalkombat.com/es-es/roster/sonya-blade
-- Mai es una kunoichi que usa abanicos como armas.
-- https://www.snk-corp.co.jp/us/games/kof-xv/characters/characters_mai.php
-- Qui-Gon es un Maestro Jedi, estudioso de la Fuerza y usuario de sable de luz.
-- https://www.starwars.com/databank/qui-gon-jinn/
-- Lewis Capaldi es compositor y nació en Glasgow, Escocia.
-- https://www.allmusic.com/artist/lewis-capaldi-mn0003640168
-- Michael Scofield es ingeniero estructural y protagonista de Prison Break.
-- https://www.netflix.com/tudum/articles/prison-break-release-date-news

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    -- Jax Briggs: humano, adulto, militar, combatiente y usuario de prótesis.
    (4, 1489),
    (13, 1489),
    (43, 1489),
    (38, 1489),
    (3448, 1489),

    -- Sonya Blade: humana, adulta, oficial militar y combatiente.
    (4, 1571),
    (13, 1571),
    (43, 1571),
    (38, 1571),

    -- Mai Shiranui: humana, adulta, ninja y combatiente que usa armas.
    (4, 1520),
    (13, 1520),
    (38, 1520),
    (3451, 1520),

    -- Qui-Gon Jinn: humano, adulto, Jedi, combatiente y usuario de la Fuerza/sable.
    (4, 1548),
    (13, 1548),
    (36, 1548),
    (38, 1548),
    (3454, 1548),

    -- Lewis Capaldi: compositor y nacido en Reino Unido.
    (59, 1512),
    (1861, 1512),

    -- Michael Scofield: humano y protagonista; ya constan su genio y condición de prisionero.
    (4, 1527),
    (31, 1527)
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (4, 1489), (13, 1489), (43, 1489), (38, 1489), (3448, 1489),
        (4, 1571), (13, 1571), (43, 1571), (38, 1571),
        (4, 1520), (13, 1520), (38, 1520), (3451, 1520),
        (4, 1548), (13, 1548), (36, 1548), (38, 1548), (3454, 1548),
        (59, 1512), (1861, 1512),
        (4, 1527), (31, 1527)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 031 fallida: % relaciones nuevas faltantes',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;


-- ===== 032_auditoria_calidad_y_prioridad histórica_64.sql =====

-- ============================================================
-- 032_auditoria_calidad_y_prioridad histórica_64.sql
-- Auditoría de cobertura para perfiles seleccionados de prioridad histórica 64.
-- ============================================================

-- Fuentes:
-- Ahsoka es una ex-Jedi, líder, guerrera y usuaria de sables de luz.
-- https://www.starwars.com/databank/ahsoka-tano
-- Din Djarin es humano, cazarrecompensas y experto en combate y armas.
-- https://www.starwars.com/databank/the-mandalorian/
-- Hanzo es un adulto, arquero y asesino entrenado.
-- https://overwatch.blizzard.com/en-us/heroes/hanzo/
-- Polar (Ice Bear) es un oso antropomórfico protagonista que habla y domina artes marciales.
-- https://www.cartoonnetwork.com/ (serie We Bare Bears)
-- https://www.youtube.com/watch?v=9OkNDho8kqw
-- Thorin es el rey bajo la Montaña y líder de los enanos.
-- https://www.youtube.com/watch?v=k3Jl86HCoBE
-- Widowmaker es una adulta, asesina profesional y francotiradora.
-- https://overwatch.blizzard.com/en-us/heroes/widowmaker/
-- Arwen es hija de Elrond, posteriormente reina y elige la mortalidad.
-- https://tolkiengateway.net/wiki/Arwen

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    -- Ahsoka: líder, guerrera, poderosa y usuaria de sables de luz.
    (39, 1593),
    (38, 1593),
    (36, 1593),
    (3454, 1593),
    (31, 1593),

    -- Din Djarin: humano, combatiente, protagonista y usuario de armas de fuego.
    (4, 1614),
    (38, 1614),
    (3452, 1614),
    (31, 1614),

    -- Hanzo: humano, adulto y asesino entrenado; ya constan arco y combate.
    (4, 1628),
    (13, 1628),
    (3219, 1628),

    -- Polar: animal parlante, combatiente y protagonista.
    (3257, 1670),
    (38, 1670),
    (31, 1670),

    -- Thorin: realeza, líder, guerrero, protagonista y usuario de armas.
    (40, 1691),
    (39, 1691),
    (38, 1691),
    (31, 1691),
    (3451, 1691),

    -- Widowmaker: humana, adulta, asesina profesional y francotiradora.
    (4, 1696),
    (13, 1696),
    (3219, 1696),
    (3452, 1696),

    -- Arwen: miembro de la realeza y longeva/inmortal por su naturaleza élfica.
    (40, 1600),
    (103, 1600)
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (39, 1593), (38, 1593), (36, 1593), (3454, 1593), (31, 1593),
        (4, 1614), (38, 1614), (3452, 1614), (31, 1614),
        (4, 1628), (13, 1628), (3219, 1628),
        (3257, 1670), (38, 1670), (31, 1670),
        (40, 1691), (39, 1691), (38, 1691), (31, 1691), (3451, 1691),
        (4, 1696), (13, 1696), (3219, 1696), (3452, 1696),
        (40, 1600), (103, 1600)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 032 fallida: % relaciones nuevas faltantes',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;


-- ===== 033_auditoria_calidad_y_prioridad histórica_63.sql =====

-- ============================================================
-- 033_auditoria_calidad_y_prioridad histórica_63.sql
-- Auditoría de cobertura para perfiles seleccionados de prioridad histórica 63.
-- ============================================================

-- Fuentes:
-- Austin Powers es un agente secreto británico y protagonista adulto.
-- https://iconfilmdistribution.co.uk/our-films/austin-powers
-- Garen es guerrero de la Vanguardia, de la familia Crownguard y porta una espada.
-- https://www.leagueoflegends.com/es-es/champions/garen/
-- Hawk Moth es Gabriel Agreste y obtiene poderes del Miraculous de la Mariposa.
-- https://www.miraculousladybug.com/characters/hawk-moth/
-- Poison Ivy controla la vida vegetal mediante sus poderes.
-- https://www.dc.com/characters/poison-ivy
-- Ladybug es una estudiante de secundaria, superheroína y usa un yo-yo.
-- https://miraculous.com/characters/ladybug/
-- Swiper es un zorro que roba objetos y habla.
-- https://www.paramountplus.com/sneak-peak/meet-the-characters-from-dora-the-explorer/
-- Sage posee habilidades Radiant de curación y resurrección, y lidera el entrenamiento.
-- https://playvalorant.com/en-us/agents/sage/

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    -- Austin Powers: humano y adulto; ya constan protagonismo y espionaje.
    (4, 1708),
    (13, 1708),

    -- Garen: humano, adulto, líder y usuario de espada.
    (4, 1737),
    (13, 1737),
    (39, 1737),
    (3454, 1737),

    -- Hawk Moth: humano, adulto y usuario de poderes del Miraculous.
    (4, 1743),
    (13, 1743),
    (36, 1743),

    -- Poison Ivy: controla plantas mediante sus poderes.
    (36, 1745),

    -- Ladybug: humana, menor, protagonista, superheroína, poderosa y usa su yo-yo.
    (4, 1765),
    (14, 1765),
    (31, 1765),
    (34, 1765),
    (36, 1765),
    (3451, 1765),

    -- Swiper: zorro antropomórfico y ladrón.
    (1527, 1810),
    (3247, 1810),

    -- Sage: sus habilidades Radiant son poderes extraordinarios y ejerce liderazgo.
    (36, 1799),
    (39, 1799)
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (4, 1708), (13, 1708),
        (4, 1737), (13, 1737), (39, 1737), (3454, 1737),
        (4, 1743), (13, 1743), (36, 1743),
        (36, 1745),
        (4, 1765), (14, 1765), (31, 1765), (34, 1765), (36, 1765), (3451, 1765),
        (1527, 1810), (3247, 1810),
        (36, 1799), (39, 1799)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 033 fallida: % relaciones nuevas faltantes',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;


-- ===== 034_auditoria_calidad_y_prioridad histórica_62.sql =====

-- ============================================================
-- 034_auditoria_calidad_y_prioridad histórica_62.sql
-- Auditoría de cobertura para perfiles seleccionados de prioridad histórica 62.
-- ============================================================

-- Fuentes:
-- BoJack es un caballo protagonista y antiguo actor de televisión.
-- https://www.netflix.com/title/70300800
-- Charlie Harper es un adulto, escritor de jingles y músico.
-- https://www.youtube.com/watch?v=kzikurR6Kxk
-- Diablo es el Señor del Terror y uno de los Prime Evils.
-- https://news.blizzard.com/en-us/article/24055600/face-the-lord-of-terror-in-diablo-now-available-on-battle-net
-- Johnny English es el protagonista de las misiones como agente secreto británico.
-- https://www.universalpicturesathome.com/movies/johnny-english
-- Killer Croc es un metahumano reptiliano con fuerza y resistencia aumentadas.
-- https://www.dc.com/characters/killer-croc
-- Sylvanas fue transformada en banshee, lideró a los Renegados y fue Ranger-General.
-- https://worldofwarcraft.blizzard.com/en-us/news/3608311/leaders-of-the-alliance-and-horde-sylvanas-windrunner
-- Thrall fue chamán, guerrero y jefe de guerra de la Horda.
-- https://worldofwarcraft.blizzard.com/en-us/news/1831391

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    -- BoJack: caballo antropomórfico, adulto, actor y protagonista.
    (1527, 1835),
    (13, 1835),
    (61, 1835),
    (31, 1835),

    -- Charlie Harper: humano adulto, músico, compositor y protagonista.
    (4, 1840),
    (13, 1840),
    (57, 1840),
    (59, 1840),
    (31, 1840),

    -- Diablo: antagonista, líder, con poderes y uso de magia.
    (32, 1855),
    (39, 1855),
    (36, 1855),
    (37, 1855),

    -- Johnny English: protagonista de sus películas.
    (31, 1899),

    -- Killer Croc: monstruo/metahumano con fuerza extraordinaria y capacidad de combate.
    (8, 1909),
    (36, 1909),
    (38, 1909),

    -- Sylvanas: ser sobrenatural, líder, guerrera, no-muerta y arquera.
    (6, 1966),
    (39, 1966),
    (38, 1966),
    (3254, 1966),
    (3450, 1966),

    -- Thrall: líder, guerrero, chamán y usuario de poderes elementales.
    (39, 1968),
    (38, 1968),
    (37, 1968),
    (36, 1968)
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (1527, 1835), (13, 1835), (61, 1835), (31, 1835),
        (4, 1840), (13, 1840), (57, 1840), (59, 1840), (31, 1840),
        (32, 1855), (39, 1855), (36, 1855), (37, 1855),
        (31, 1899),
        (8, 1909), (36, 1909), (38, 1909),
        (6, 1966), (39, 1966), (38, 1966), (3254, 1966), (3450, 1966),
        (39, 1968), (38, 1968), (37, 1968), (36, 1968)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 034 fallida: % relaciones nuevas faltantes',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;


-- ===== 035_auditoria_calidad_y_prioridad histórica_61.sql =====

-- ============================================================
-- 035_auditoria_calidad_y_prioridad histórica_61.sql
-- Auditoría de cobertura para perfiles seleccionados de prioridad histórica 61.
-- ============================================================

-- Fuentes:
-- Chespirito fue escritor, guionista, compositor, actor, director y productor.
-- https://chespirito.com/quien-es-roberto-gomez-bolanos/?lang=es-es
-- Don Francisco es un presentador chileno de televisión.
-- https://www.paho.org/en/champions-health/mario-kreutzberger-don-francisco
-- Ken es uno de los personajes centrales de Barbie.
-- https://www.barbie-themovie.com/synopsis/
-- Sharpay es alumna de East High y figura central del club de teatro.
-- https://www.disneyplus.com/explore/articles/high-school-musical-anniversary
-- Billy Batson es un niño de 14 años que se transforma en Shazam.
-- https://www.dc.com/characters/shazam
-- Soap MacTavish es operador de fuerzas especiales y experto en combate.
-- https://www.callofduty.com/uk/en/blog/2022/10/call-of-duty-modern-warfare-II-campaign-early-access-launch-overview
-- Steve Irwin fue adulto, presentador y fundador de una organización de conservación.
-- https://australiazoo.com.au/about-us/the-irwins/steve/
-- Troy Bolton es estudiante, capitán de baloncesto y cantante.
-- https://www.disneyplus.com/explore/articles/high-school-musical-anniversary

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    -- Chespirito: guionista, escritor, director, productor y compositor.
    (3536, 1990),
    (63, 1990),
    (62, 1990),
    (2220, 1990),
    (59, 1990),

    -- Don Francisco: humano; ya consta como presentador y persona real.
    (4, 2000),

    -- Ken: adulto y protagonista de Barbie.
    (13, 2037),
    (31, 2037),

    -- Sharpay: humana, menor, estudiante, cantante y actriz.
    (4, 2074),
    (14, 2074),
    (1171, 2074),
    (58, 2074),
    (61, 2074),

    -- Shazam: Billy Batson es humano, menor, protagonista y tiene poderes e identidad secreta.
    (4, 2076),
    (14, 2076),
    (31, 2076),
    (36, 2076),
    (129, 2076),

    -- Soap MacTavish: adulto, combatiente y protagonista.
    (13, 2079),
    (38, 2079),
    (31, 2079),

    -- Steve Irwin: adulto y fundador/líder de Wildlife Warriors.
    (13, 2082),
    (39, 2082),

    -- Troy Bolton: humano, menor, estudiante, protagonista, deportista y cantante.
    (4, 2088),
    (14, 2088),
    (1171, 2088),
    (31, 2088),
    (49, 2088),
    (58, 2088)
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (3536, 1990), (63, 1990), (62, 1990), (2220, 1990), (59, 1990),
        (4, 2000),
        (13, 2037), (31, 2037),
        (4, 2074), (14, 2074), (1171, 2074), (58, 2074), (61, 2074),
        (4, 2076), (14, 2076), (31, 2076), (36, 2076), (129, 2076),
        (13, 2079), (38, 2079), (31, 2079),
        (13, 2082), (39, 2082),
        (4, 2088), (14, 2088), (1171, 2088), (31, 2088), (49, 2088), (58, 2088)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 035 fallida: % relaciones nuevas faltantes',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;


-- ===== 036_auditoria_calidad_y_prioridad histórica_60.sql =====

-- ============================================================
-- 036_auditoria_calidad_y_prioridad histórica_60.sql
-- Auditoría de cobertura para perfiles seleccionados de prioridad histórica 60.
-- ============================================================

-- Fuentes:
-- Artorias es un caballero humano corrompido por el Abismo.
-- https://darksouls.wiki.fextralife.com/Artorias+the+Abysswalker
-- Beast Boy es un adolescente humano con capacidad de transformarse en animales.
-- https://www.dc.com/characters/beast-boy
-- Constantine es humano, adulto, protagonista, mago y estafador/conman.
-- https://www.dc.com/characters/john-constantine
-- Hornet es una guerrera que protagoniza Hollow Knight: Silksong y combate con aguja.
-- https://store.steampowered.com/app/1030300/Hollow_Knight_Silksong/
-- Shohei Ohtani es adulto y jugador profesional de béisbol.
-- https://www.mlb.com/player/shohei-ohtani-660271
-- Wayne Gretzky es adulto y jugador profesional de hockey.
-- https://www.nhlpa.com/player/9345/wayne-gretzky/

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    -- Artorias: humano adulto; ya constan guerrero, espada y antagonismo.
    (4, 2107),
    (13, 2107),

    -- Beast Boy: humano, adolescente, protagonista y con poderes de transformación.
    (4, 2128),
    (14, 2128),
    (31, 2128),
    (36, 2128),

    -- Constantine: humano, adulto y protagonista; ya consta magia.
    (4, 2130),
    (13, 2130),
    (31, 2130),

    -- Hornet: protagonista y usuaria de su aguja como arma.
    (31, 2155),
    (3451, 2155),

    -- Shohei Ohtani: adulto; ya constan deportista y beisbolista.
    (13, 2223),

    -- Wayne Gretzky: adulto; ya consta como deportista y nacido en Canadá.
    (13, 2238)
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (4, 2107), (13, 2107),
        (4, 2128), (14, 2128), (31, 2128), (36, 2128),
        (4, 2130), (13, 2130), (31, 2130),
        (31, 2155), (3451, 2155),
        (13, 2223),
        (13, 2238)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 036 fallida: % relaciones nuevas faltantes',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;

-- ===== Bloque histórico de origen: 016_enriquecimiento_popularidad_59_52.sql =====

-- ===== 037_auditoria_calidad_y_prioridad histórica_59.sql =====

-- ============================================================
-- 037_auditoria_calidad_y_prioridad histórica_59.sql
-- Auditoría de cobertura para perfiles seleccionados de prioridad histórica 59.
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


-- ===== 038_auditoria_calidad_y_prioridad histórica_58.sql =====

-- ============================================================
-- 038_auditoria_calidad_y_prioridad histórica_58.sql
-- Auditoría de cobertura para perfiles seleccionados de prioridad histórica 58.
-- ============================================================

-- Fuentes:
-- Atom Eve es una superheroína humana adolescente con poderes.
-- https://imagecomics.com/comics/series/invincible
-- Hellboy es un demonio adulto e investigador paranormal que combate con armas.
-- https://images.darkhorse.com/darkhorse/index_images/blog/hellboy_timeline.pdf
-- Julia Child fue cocinera, autora y presentadora de televisión.
-- https://www.pbs.org/food/chefs/julia-child
-- Pyra es una Blade ígnea, Aegis y personaje central de Xenoblade Chronicles 2.
-- https://www.nintendo.com/en-gb/News/2017/November/Meet-some-of-the-cast-of-Xenoblade-Chronicles-2-1303597.html
-- Zelensky fue actor, guionista, productor, comediante y presidente de Ucrania.
-- https://www.president.gov.ua/en/president/biografiya
-- Checo Pérez es adulto y nació en Guadalajara, México.
-- https://www.formula1.com/en/drivers/sergio-perez
-- Doctor Manhattan fue humano y adquiere existencia y poderes extraordinarios.
-- https://www.dc.com/characters/watchmen
-- Mark Grayson/Invincible es un adolescente protagonista con poderes y fuerza sobrehumana.
-- https://imagecomics.com/comics/series/invincible

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    -- Atom Eve: humana, menor y protagonista.
    (4, 2360),
    (14, 2360),
    (31, 2360),

    -- Hellboy: adulto, combatiente y usuario de armas de fuego.
    (13, 2395),
    (38, 2395),
    (3452, 2395),

    -- Julia Child: adulta, escritora y presentadora.
    (13, 2411),
    (63, 2411),
    (67, 2411),

    -- Pyra: personaje central de Xenoblade Chronicles 2.
    (31, 2461),

    -- Zelensky: adulto, líder, actor, comediante, guionista y productor.
    (13, 2485),
    (39, 2485),
    (61, 2485),
    (66, 2485),
    (3536, 2485),
    (2220, 2485),

    -- Checo Pérez: adulto y nacido en México.
    (13, 2370),
    (1875, 2370),

    -- Doctor Manhattan: antiguo humano, adulto, sobrenatural e inmortal.
    (4, 2379),
    (13, 2379),
    (6, 2379),
    (103, 2379),

    -- Invincible: adolescente, protagonista y combatiente.
    (14, 2400),
    (31, 2400),
    (38, 2400)
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (4, 2360), (14, 2360), (31, 2360),
        (13, 2395), (38, 2395), (3452, 2395),
        (13, 2411), (63, 2411), (67, 2411),
        (31, 2461),
        (13, 2485), (39, 2485), (61, 2485), (66, 2485), (3536, 2485), (2220, 2485),
        (13, 2370), (1875, 2370),
        (4, 2379), (13, 2379), (6, 2379), (103, 2379),
        (14, 2400), (31, 2400), (38, 2400)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 038 fallida: % relaciones nuevas faltantes',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;


-- ===== 039_auditoria_calidad_y_prioridad histórica_57.sql =====

-- ============================================================
-- 039_auditoria_calidad_y_prioridad histórica_57.sql
-- Auditoría de cobertura para perfiles seleccionados de prioridad histórica 57.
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


-- ===== 040_auditoria_calidad_y_prioridad histórica_56.sql =====

-- ============================================================
-- 040_auditoria_calidad_y_prioridad histórica_56.sql
-- Auditoría de cobertura para perfiles seleccionados de prioridad histórica 56.
-- ============================================================

-- Fuentes:
-- José Lezama Lima fue poeta, ensayista y novelista cubano.
-- https://poets.org/poet/jose-lezama-lima
-- Ricitos de Oro es una niña humana en el cuento tradicional.
-- https://www.britannica.com/topic/Goldilocks-and-the-Three-Bears
-- Zipi es un niño estudiante y protagonista del cómic español.
-- https://www.cervantes.es/bibliotecas_documentacion_espanol/creadores/escobar.htm
-- Eddie Guerrero fue luchador profesional de WWE.
-- https://www.wwe.com/superstars/eddieguerrero
-- Mortadelo es un agente secreto adulto con capacidad de disfrazarse.
-- https://www.paf.com/mortadelo-y-filemon/personajes
-- Nicolás Guillén fue poeta y periodista cubano.
-- https://www.loc.gov/item/n50018817/nicolas-guillen-cuba-1902-1989/
-- Valkyrae es creadora de contenido de YouTube y copropietaria de 100 Thieves.
-- https://100thieves.com/pages/valkyraes-bio

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    -- José Lezama Lima: poeta; ya consta como escritor.
    (3556, 2658),

    -- Ricitos de Oro: humana; ya consta como menor y protagonista.
    (4, 2692),

    -- Zipi: humano y estudiante.
    (4, 2728),
    (1171, 2728),

    -- Eddie Guerrero: adulto; ya consta como luchador profesional.
    (13, 2631),

    -- Mortadelo: adulto y agente secreto; sus disfraces no se modelan como transformación sobrenatural.
    (13, 2680),
    (3258, 2680),

    -- Nicolás Guillén: periodista; ya consta como escritor y poeta.
    (72, 2683),

    -- Valkyrae: youtuber y empresaria/copropietaria.
    (68, 2716),
    (46, 2716)
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (3556, 2658),
        (4, 2692),
        (4, 2728), (1171, 2728),
        (13, 2631),
        (13, 2680), (3258, 2680),
        (72, 2683),
        (68, 2716), (46, 2716)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 040 fallida: % relaciones nuevas faltantes',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;


-- ===== 041_auditoria_calidad_y_prioridad histórica_55.sql =====

-- ============================================================
-- 041_auditoria_calidad_y_prioridad histórica_55.sql
-- Auditoría de cobertura para perfiles seleccionados de prioridad histórica 55.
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


-- ===== 042_auditoria_calidad_y_prioridad histórica_54.sql =====

-- ============================================================
-- 042_auditoria_calidad_y_prioridad histórica_54.sql
-- Auditoría de cobertura para perfiles seleccionados de prioridad histórica 54.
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


-- ===== 043_auditoria_calidad_y_prioridad histórica_53.sql =====

-- ============================================================
-- 043_auditoria_calidad_y_prioridad histórica_53.sql
-- Auditoría de cobertura para perfiles seleccionados de prioridad histórica 53.
-- ============================================================

-- Fuentes:
-- Bloody Mary es una aparición fantasmal de una leyenda urbana.
-- https://folklore.usc.edu/bloody-mary-american-urban-legend/
-- La Siguanaba es una mujer sobrenatural que atrae y daña a sus víctimas.
-- https://folklore.usc.edu/la-siguanaba-2/
-- El Silbón es un espectro vengativo del folclore venezolano.
-- https://digitalcommons.unf.edu/pandion_unf/vol5/iss1/6/
-- André the Giant fue luchador y actor, además de adulto.
-- https://www.wwe.com/superstars/andrethegiant
-- Diego Forlán fue futbolista profesional uruguayo.
-- https://www.un.org/youthaffairs/en/diego-forlan-0
-- Jackie Robinson fue adulto y activista por los derechos civiles.
-- https://www.archives.gov/education/lessons/jackie-robinson
-- Andy Murray es tenista profesional adulto.
-- https://www.atptour.com/en/players/andy-murray/mc10/overview
-- Wilt Chamberlain fue adulto, jugador de baloncesto y actor.
-- https://www.nba.com/sixers/76ers-alumni/wilt-chamberlain

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    -- Bloody Mary: figura antagonista de la leyenda urbana.
    (32, 3054),

    -- La Siguanaba: antagonista y villana folclórica.
    (32, 3114),
    (33, 3114),

    -- El Silbón: antagonista y villano espectral.
    (32, 3077),
    (33, 3077),

    -- André the Giant: adulto y actor, además de luchador profesional.
    (13, 3043),
    (61, 3043),

    -- Diego Forlán: adulto; ya consta como futbolista y deportista.
    (13, 3072),

    -- Jackie Robinson: adulto y activista por los derechos civiles.
    (13, 3098),

    -- Andy Murray: adulto; ya consta como tenista.
    (13, 3042),

    -- Wilt Chamberlain: adulto y actor, además de baloncestista.
    (13, 3161),
    (61, 3161)
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (32, 3054),
        (32, 3114), (33, 3114),
        (32, 3077), (33, 3077),
        (13, 3043), (61, 3043),
        (13, 3072),
        (13, 3098),
        (13, 3042),
        (13, 3161), (61, 3161)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 043 fallida: % relaciones nuevas faltantes',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;


-- ===== 044_auditoria_calidad_y_prioridad histórica_52.sql =====

-- ============================================================
-- 044_auditoria_calidad_y_prioridad histórica_52.sql
-- Auditoría de cobertura para perfiles seleccionados de prioridad histórica 52.
-- ============================================================

-- Fuentes:
-- Jesús y Moisés son figuras adultas y centrales de las tradiciones bíblicas.
-- https://www.britannica.com/biography/Jesus
-- https://www.britannica.com/biography/Moses-Hebrew-prophet
-- Selena Quintanilla fue cantante, compositora y bailarina.
-- https://www.tshaonline.org/handbook/entries/quintanilla-perez-selena-selena
-- Bret Hart tuvo una carrera de lucha profesional y experiencia como actor.
-- https://brethart.com/bio/
-- Miroslav Klose es adulto y actualmente entrenador de fútbol.
-- https://datencenter.dfb.de/en/data-center/people/miroslav-klose/coach
-- Shinji Kagawa es adulto y futbolista profesional.
-- https://www.cerezo.jp/en/team/players/shinji_kagawa/
-- Atreus es un personaje jugable, humano y capaz de transformarse en lobo.
-- https://www.playstation.com/es-es/editorial/god-of-war-ragnarok-evolution-of-atreus/

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    -- Jesús: adulto y líder espiritual.
    (13, 3235),
    (39, 3235),

    -- Moisés: adulto; ya consta como líder.
    (13, 3266),

    -- Selena: compositora y bailarina, además de cantante y música.
    (59, 3295),
    (60, 3295),

    -- Bret Hart: adulto y actor, además de luchador profesional.
    (13, 3188),
    (61, 3188),

    -- Miroslav Klose: adulto y entrenador/director técnico.
    (13, 3265),
    (56, 3265),

    -- Shinji Kagawa: adulto; ya consta como futbolista profesional.
    (13, 3297),

    -- Atreus: protagonista, con poderes y capacidad de transformarse en lobo.
    (31, 3182),
    (36, 3182),
    (3404, 3182)
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (13, 3235), (39, 3235),
        (13, 3266),
        (59, 3295), (60, 3295),
        (13, 3188), (61, 3188),
        (13, 3265), (56, 3265),
        (13, 3297),
        (31, 3182), (36, 3182), (3404, 3182)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 044 fallida: % relaciones nuevas faltantes',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;

-- ===== Bloque histórico de origen: 017_cierre_y_cobertura_global.sql =====

-- ===== 045_auditoria_calidad_y_prioridad histórica_51.sql =====

-- ============================================================
-- 045_auditoria_calidad_y_prioridad histórica_51.sql
-- Auditoría de cobertura para perfiles seleccionados de prioridad histórica 51.
-- ============================================================

-- Fuentes:
-- Satanás es una figura sobrenatural antagonista de las tradiciones abrahámicas.
-- https://www.britannica.com/topic/Satan
-- Mahoma y Buda son figuras adultas de sus respectivas tradiciones religiosas.
-- https://www.britannica.com/biography/Muhammad
-- https://www.britannica.com/biography/Buddha-founder-of-Buddhism
-- Kelly Kelly fue luchadora profesional de WWE.
-- https://www.wwe.com/superstars/kellykelly
-- Oscar Pistorius fue atleta sudafricano.
-- https://www.paralympic.org/oscar-pistorius
-- Xabi Alonso, Raúl González y Steve Nash han ejercido como entrenadores.
-- https://www.realmadrid.com/es-ES/futbol/primer-equipo-masculino/plantilla/xabi-alonso/
-- https://www.realmadrid.com/es-ES/noticias/club/comunicados/comunicado-oficial-raul-27-05-2025
-- https://nbacoaches.com/steve-nash/

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    -- Satanás: antagonista; ya consta como villano sobrenatural.
    (32, 3462),

    -- Mahoma: adulto; ya consta como figura histórica, religiosa y líder.
    (13, 3412),

    -- Buda: adulto; ya consta como figura histórica, religiosa y líder.
    (13, 3342),

    -- Kelly Kelly: adulta; ya consta como luchadora profesional.
    (13, 3399),

    -- Oscar Pistorius: adulto; ya consta como atleta y deportista.
    (13, 3432),

    -- Xabi Alonso: adulto y entrenador/director técnico.
    (13, 3481),
    (56, 3481),

    -- Raúl González: adulto y entrenador/director técnico.
    (13, 3442),
    (56, 3442),

    -- Steve Nash: adulto y entrenador/director técnico.
    (13, 3467),
    (56, 3467)
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (32, 3462),
        (13, 3412),
        (13, 3342),
        (13, 3399),
        (13, 3432),
        (13, 3481), (56, 3481),
        (13, 3442), (56, 3442),
        (13, 3467), (56, 3467)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 045 fallida: % relaciones nuevas faltantes',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;


-- ===== 046_auditoria_calidad_y_prioridad histórica_50.sql =====

-- ============================================================
-- 046_auditoria_calidad_y_prioridad histórica_50.sql
-- Auditoría de cobertura para perfiles seleccionados de prioridad histórica 50.
-- Cierra el recorrido de prioridad histórica 71–50.
-- ============================================================

-- Fuentes:
-- Helena de Troya es humana y adulta en la tradición mitológica.
-- https://www.britannica.com/topic/Helen-of-Troy-Greek-mythology
-- Luka Dončić es adulto y jugador profesional de baloncesto.
-- https://www.nba.com/player/1629029/luka-doncic/profile
-- Niki Lauda fue piloto de carreras y empresario de aviación.
-- https://www.formula1.com/en/information/drivers-hall-of-fame-niki-lauda.2Ye7VYWdXwhb97ZqLyxvX
-- Perseus es un héroe mitológico humano que derrota a Medusa con armas.
-- https://www.theoi.com/Heros/Perseus.html
-- Odiseo es humano, adulto, rey, guerrero y protagonista de la Odisea.
-- https://www.nationalgeographic.com/history/article/the-odyssey-odysseus-journey
-- El Principito es un niño humano protagonista de la novela de Saint-Exupéry.
-- https://www.lepetitprince.com/en/
-- GLaDOS es la inteligencia artificial antagonista de Portal.
-- https://www.thinkwithportals.com/
-- Andy Roddick es adulto y extenista profesional.
-- https://www.atptour.com/en/players/andy-roddick/r485/bio
-- Anna Kournikova es adulta y extenista profesional.
-- https://www.wtatennis.com/players/110375/anna-kournikova
-- D.Va es una adulta, exjugadora profesional y piloto de un meca.
-- https://overwatch.blizzard.com/es-es/heroes/dva/
-- Guile es un adulto, militar y combatiente con técnicas de energía.
-- https://news.capcomusa.com/2022/06/09/guile-returns-in-street-fighter-6-along-with-his-sonic-swagger/
-- Pep Guardiola es adulto, entrenador y líder de equipos de fútbol.
-- https://www.premierleague.com/en/news/4374003/meet-the-202526-premier-league-clubs-managers
-- Julio Iglesias es adulto, cantante, compositor y actor.
-- https://www.julioiglesias.com/biography/

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    -- Helena de Troya: humana y adulta; ya consta como realeza.
    (4, 3563),
    (13, 3563),

    -- Luka Dončić: adulto; ya consta como baloncestista.
    (13, 3614),

    -- Niki Lauda: adulto, piloto de carreras y empresario.
    (13, 3641),
    (3261, 3641),
    (46, 3641),

    -- Perseus: humano, protagonista y usuario de espada.
    (4, 3645),
    (31, 3645),
    (3454, 3645),

    -- Odiseo: humano, adulto y protagonista.
    (4, 3686),
    (13, 3686),
    (31, 3686),

    -- El Principito: humano; ya consta como menor y protagonista.
    (4, 3534),

    -- GLaDOS: antagonista; ya consta como robot, villana y genio.
    (32, 3547),

    -- Andy Roddick: adulto; ya consta como tenista.
    (13, 3493),

    -- Anna Kournikova: adulta; ya consta como tenista.
    (13, 3494),

    -- D.Va: adulta, heroína y usuaria de armamento.
    (13, 3521),
    (34, 3521),
    (3451, 3521),
    (3452, 3521),

    -- Guile: adulto y con técnicas de energía extraordinarias.
    (13, 3557),
    (36, 3557),

    -- Pep Guardiola: adulto y líder; ya consta como entrenador.
    (13, 3586),
    (39, 3586),

    -- Julio Iglesias: adulto, compositor y actor, además de cantante.
    (13, 3590),
    (59, 3590),
    (61, 3590)
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (4, 3563), (13, 3563),
        (13, 3614),
        (13, 3641), (3261, 3641), (46, 3641),
        (4, 3645), (31, 3645), (3454, 3645),
        (4, 3686), (13, 3686), (31, 3686),
        (4, 3534),
        (32, 3547),
        (13, 3493),
        (13, 3494),
        (13, 3521), (34, 3521), (3451, 3521), (3452, 3521),
        (13, 3557), (36, 3557),
        (13, 3586), (39, 3586),
        (13, 3590), (59, 3590), (61, 3590)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 046 fallida: % relaciones nuevas faltantes',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;


-- ===== 047_auditoria_cobertura_global_71_70.sql =====

-- ============================================================
-- 047_auditoria_cobertura_global_71_70.sql
-- Barrido complementario de perfiles con menor cobertura en prioridad histórica 71–70.
-- ============================================================

-- Fuentes:
-- Beetlejuice es un demonio fantasmal y agente del caos.
-- https://www.youtube.com/watch?v=t80XeiXBsks
-- Charles Manson fue adulto y líder de la Manson Family.
-- https://www.britannica.com/biography/Charles-Manson
-- Sabretooth es un mutante humano con fuerza, sentidos y regeneración sobrehumanos.
-- https://www.marvel.com/characters/sabretooth
-- Escanor posee el poder Sunshine y capacidades físicas extraordinarias.
-- https://7-taizai.net/character/
-- Fred Jones tiene 17 años, es humano y líder de Mystery Inc.
-- https://mysteryincorporated.com/characters/fred-jones
-- Juggernaut es Cain Marko, un humano potenciado por Cyttorak.
-- https://www.marvel.com/characters/juggernaut
-- Missasinfonia es creador de contenido y streamer.
-- https://www.youtube.com/@Missasinfonia
-- Omara Portuondo es cantante y bailarina cubana.
-- https://www.cubanosfamosos.com/es/omara-portuondo
-- Osamu Dazai posee la habilidad sobrenatural No Longer Human.
-- https://bungostraydogs.jp/character/
-- Pedro Picapiedra y George Jetson son padres y protagonistas de sus series.
-- https://www.youtube.com/watch?v=wb46p0Lgaus
-- Velma Dinkley tiene 15 años, es humana, investigadora y estudiante.
-- https://mysteryincorporated.com/characters/velma-dinkley
-- Wilma Picapiedra es humana, adulta y madre.
-- https://www.wbshop.com/collections/the-flintstones
-- Brutus/Bluto es humano y principal némesis de Popeye.
-- https://www.chesterpubliclibrary.com/popeye/
-- Commander Shepard es humano, soldado y comandante de la Alianza.
-- https://eaassets-a.akamaihd.net/eahelp/manuals/mass-effect-manuals_PC_en_US.pdf
-- Duke Nukem es el protagonista y héroe de su franquicia.
-- https://www.gearboxsoftware.com/game/duke-nukem/
-- Garrus es un turiano francotirador y líder de una fuerza de operaciones.
-- https://gear.bioware.com/products/mass-effect-garrus-pvc-statue
-- Mysterio es Quentin Beck, humano adulto y antagonista de Spider-Man.
-- https://www.marvel.com/characters/mysterio
-- Sandman es humano, antagonista y puede convertir su cuerpo en arena.
-- https://www.marvel.com/characters/sandman-william-baker/in-comics
-- Saori Kido es la reencarnación de Athena, diosa y protagonista de Saint Seiya.
-- https://saintseiya.fandom.com/es/wiki/Saori_Kido

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    -- Beetlejuice: antagonista de la película original.
    (32, 782),

    -- Charles Manson: adulto y líder de la Manson Family.
    (13, 788),
    (39, 788),

    -- Sabretooth: mutante humano con poderes y capacidad de combate.
    (4, 791),
    (36, 791),
    (38, 791),

    -- Escanor: adulto, con poderes y guerrero.
    (13, 800),
    (36, 800),
    (38, 800),

    -- Fred Jones: humano, menor, estudiante, protagonista y líder.
    (4, 803),
    (14, 803),
    (1171, 803),
    (31, 803),
    (39, 803),

    -- Juggernaut: humano y combatiente.
    (4, 817),
    (38, 817),

    -- Missasinfonia: adulto y streamer.
    (13, 835),
    (69, 835),

    -- Omara Portuondo: adulta y bailarina.
    (13, 838),
    (60, 838),

    -- Osamu Dazai: su habilidad ficticia es sobrenatural.
    (36, 839),

    -- Pedro Picapiedra: humano, adulto, protagonista y padre.
    (4, 844),
    (13, 844),
    (31, 844),
    (3259, 844),

    -- George Jetson: humano, adulto, protagonista y padre.
    (4, 853),
    (13, 853),
    (31, 853),
    (3259, 853),

    -- Velma: humana, menor, estudiante, protagonista y genio.
    (4, 857),
    (14, 857),
    (1171, 857),
    (31, 857),
    (3244, 857),

    -- Wilma Picapiedra: humana, adulta, madre y protagonista.
    (4, 858),
    (13, 858),
    (3249, 858),
    (31, 858),

    -- Brutus: humano adulto, antagonista y villano.
    (4, 878),
    (13, 878),
    (32, 878),
    (33, 878),

    -- Commander Shepard: humano adulto, protagonista, líder, guerrero y usuario de armas de fuego.
    (4, 885),
    (13, 885),
    (31, 885),
    (39, 885),
    (38, 885),
    (3452, 885),

    -- Duke Nukem: humano adulto, protagonista, héroe y guerrero.
    (4, 897),
    (13, 897),
    (31, 897),
    (34, 897),
    (38, 897),

    -- Garrus Vakarian: adulto, combatiente, líder y usuario de armas de fuego.
    (13, 911),
    (38, 911),
    (39, 911),
    (3452, 911),

    -- Mysterio: humano adulto; ya constan antagonismo y villanía.
    (4, 951),
    (13, 951),

    -- Sandman: humano adulto, antagonista y cambiaformas.
    (4, 972),
    (13, 972),
    (32, 972),
    (3404, 972),

    -- Saori Kido: deidad, menor, protagonista, poderosa y líder.
    (7, 973),
    (14, 973),
    (31, 973),
    (36, 973),
    (39, 973)
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (32, 782),
        (13, 788), (39, 788),
        (4, 791), (36, 791), (38, 791),
        (13, 800), (36, 800), (38, 800),
        (4, 803), (14, 803), (1171, 803), (31, 803), (39, 803),
        (4, 817), (38, 817),
        (13, 835), (69, 835),
        (13, 838), (60, 838),
        (36, 839),
        (4, 844), (13, 844), (31, 844), (3259, 844),
        (4, 853), (13, 853), (31, 853), (3259, 853),
        (4, 857), (14, 857), (1171, 857), (31, 857), (3244, 857),
        (4, 858), (13, 858), (3249, 858), (31, 858),
        (4, 878), (13, 878), (32, 878), (33, 878),
        (4, 885), (13, 885), (31, 885), (39, 885), (38, 885), (3452, 885),
        (4, 897), (13, 897), (31, 897), (34, 897), (38, 897),
        (13, 911), (38, 911), (39, 911), (3452, 911),
        (4, 951), (13, 951),
        (4, 972), (13, 972), (32, 972), (3404, 972),
        (7, 973), (14, 973), (31, 973), (36, 973), (39, 973)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 047 fallida: % relaciones nuevas faltantes',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;


-- ===== 048_auditoria_cobertura_global_69_68.sql =====

-- ============================================================
-- 048_auditoria_cobertura_global_69_68.sql
-- Barrido complementario de perfiles con menor cobertura en prioridad histórica 69–68.
-- ============================================================

-- Fuentes:
-- Gwen Stacy es humana y adolescente; su versión Spider-Gwen es superheroína con poderes.
-- https://www.marvel.com/characters/spider-gwen-gwen-stacy
-- She-Ra/Adora es heroína, guerrera y líder con poderes mágicos.
-- https://www.dreamworks.com/shows/she-ra-and-the-princesses-of-power
-- Splinter es una rata antropomórfica, maestro de artes marciales y figura paterna de las Tortugas Ninja.
-- https://www.nick.com/shows/teenage-mutant-ninja-turtles
-- Abby Anderson es humana, adulta, combatiente y protagonista de The Last of Us Part II.
-- https://www.playstation.com/en-us/the-last-of-us/
-- Dante es un híbrido humano-demonio que usa espada, pistolas y poderes sobrenaturales.
-- https://static.capcom.com/manuals/dmcdevilmaycry/DMCDEVILMAYCRY_PS3_DMNL_ES.pdf
-- El Grinch es un adulto y protagonista de su historia.
-- https://www.illumination.com/movie/dr-seuss-the-grinch/
-- Kero es una bestia guardiana antropomórfica y parlante.
-- https://ccsakura-official.com/
-- Kraven es humano, adulto y cazador/combatiente.
-- https://www.marvel.com/characters/kraven-sergei-kravinoff
-- Lady Dimitrescu es una humana mutada, adulta y antagonista con poderes.
-- https://www.residentevil.com/village/us/
-- Michonne es humana, adulta, combatiente y usuaria de katana.
-- https://www.si.edu/object/nmah_1862584
-- Mr. X es un Tyrant bioorgánico de Umbrella.
-- https://blog.playstation.com/?p=207056
-- Mumm-Ra es un hechicero sobrenatural, monstruoso, transformable y villano.
-- https://thundercats.org/encyclopedia/characters/mumm-ra/
-- Shredder es líder del Foot Clan y principal villano de las Tortugas Ninja.
-- https://ninjaturtles.tv/encyclopedia/characters/shredder-2003/
-- Tai Kamiya es humano, menor, protagonista y líder de los niños elegidos.
-- https://digimon.net/reference_en/detail.php?directory_name=agumon
-- Thibaut Courtois es adulto y portero profesional.
-- https://www.realmadrid.com/en-US/football/first-team/players/thibaut-courtois
-- Virgil van Dijk es adulto y capitán del Liverpool.
-- https://www.liverpoolfc.com/team/mens/player/virgil-van-dijk

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    -- Gwen Stacy: humana, menor, superheroína y con poderes.
    (4, 1026),
    (14, 1026),
    (34, 1026),
    (36, 1026),

    -- She-Ra: humana, protagonista, heroína, poderosa, guerrera y líder.
    (4, 1074),
    (31, 1074),
    (34, 1074),
    (36, 1074),
    (38, 1074),
    (39, 1074),

    -- Splinter: animal antropomórfico, parlante, guerrero, líder y padre adoptivo.
    (1527, 1077),
    (3257, 1077),
    (38, 1077),
    (39, 1077),
    (3259, 1077),

    -- Abby Anderson: humana, adulta, protagonista, combatiente y usuaria de armas de fuego.
    (4, 995),
    (13, 995),
    (31, 995),
    (38, 995),
    (3452, 995),

    -- Dante: humano híbrido adulto, con poderes, guerrero, espadachín y pistolero.
    (4, 1009),
    (13, 1009),
    (36, 1009),
    (38, 1009),
    (3454, 1009),
    (3452, 1009),

    -- El Grinch: adulto y protagonista.
    (13, 1017),
    (31, 1017),

    -- Kero: bestia antropomórfica y parlante.
    (1527, 1040),
    (3257, 1040),

    -- Kraven: humano, adulto, combatiente y usuario de armas.
    (4, 1043),
    (13, 1043),
    (38, 1043),
    (3451, 1043),

    -- Lady Dimitrescu: humana mutada, adulta, antagonista y poderosa.
    (4, 1044),
    (13, 1044),
    (32, 1044),
    (36, 1044),

    -- Michonne: humana adulta, protagonista, guerrera y usuaria de katana.
    (4, 1056),
    (13, 1056),
    (31, 1056),
    (38, 1056),
    (3454, 1056),

    -- Mr. X: monstruo bioorgánico, antagonista, villano y poderoso.
    (8, 1057),
    (32, 1057),
    (33, 1057),
    (36, 1057),

    -- Mumm-Ra: ser sobrenatural, monstruo, antagonista, villano, poderoso, mago, líder y cambiaformas.
    (6, 1058),
    (8, 1058),
    (32, 1058),
    (33, 1058),
    (36, 1058),
    (37, 1058),
    (39, 1058),
    (3404, 1058),

    -- Shredder: humano adulto, líder, guerrero y usuario de armas.
    (4, 1075),
    (13, 1075),
    (39, 1075),
    (38, 1075),
    (3451, 1075),

    -- Tai Kamiya: humano, menor, protagonista y líder.
    (4, 1078),
    (14, 1078),
    (31, 1078),
    (39, 1078),

    -- Thibaut Courtois: adulto; ya consta como futbolista y portero.
    (13, 1079),

    -- Virgil van Dijk: adulto y líder/capitán.
    (13, 1082),
    (39, 1082)
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (4, 1026), (14, 1026), (34, 1026), (36, 1026),
        (4, 1074), (31, 1074), (34, 1074), (36, 1074), (38, 1074), (39, 1074),
        (1527, 1077), (3257, 1077), (38, 1077), (39, 1077), (3259, 1077),
        (4, 995), (13, 995), (31, 995), (38, 995), (3452, 995),
        (4, 1009), (13, 1009), (36, 1009), (38, 1009), (3454, 1009), (3452, 1009),
        (13, 1017), (31, 1017),
        (1527, 1040), (3257, 1040),
        (4, 1043), (13, 1043), (38, 1043), (3451, 1043),
        (4, 1044), (13, 1044), (32, 1044), (36, 1044),
        (4, 1056), (13, 1056), (31, 1056), (38, 1056), (3454, 1056),
        (8, 1057), (32, 1057), (33, 1057), (36, 1057),
        (6, 1058), (8, 1058), (32, 1058), (33, 1058),
        (36, 1058), (37, 1058), (39, 1058), (3404, 1058),
        (4, 1075), (13, 1075), (39, 1075), (38, 1075), (3451, 1075),
        (4, 1078), (14, 1078), (31, 1078), (39, 1078),
        (13, 1079),
        (13, 1082), (39, 1082)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 048 fallida: % relaciones nuevas faltantes',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;


-- ===== 049_auditoria_cobertura_global_70.sql =====

-- ============================================================
-- 049_auditoria_cobertura_global_70.sql
-- Barrido final de perfiles restantes con baja cobertura en prioridad histórica 70.
-- ============================================================

-- Fuentes:
-- Ace Ventura es humano y detective de mascotas, protagonista de su película.
-- https://www.sonypictures.com/movies/aceventurapetdetective
-- Agent 47 es el protagonista humano de Hitman y un asesino profesional.
-- https://ioi.dk/hitman/the-cast
-- Aloy es cazadora, heroína y protagonista de Horizon.
-- https://www.playstation.com/en-us/games/horizon-forbidden-west/
-- Apocalypse es un mutante antiguo con poderes, inmortalidad y liderazgo.
-- https://www.marvel.com/characters/apocalypse
-- Betty Boop evolucionó hasta convertirse en una estrella animada humana.
-- https://fleischerstudios.com/betty1
-- Don Gato lidera una pandilla de gatos antropomórficos parlantes.
-- https://www.hanna-barbera.com/
-- Papá Pitufo es adulto, líder y usa magia.
-- https://www.smurf.com/
-- Marcus Fenix es humano, adulto, protagonista y líder de escuadrón.
-- https://www.gearsofwar.com/en-us/games/gears-of-war/
-- Olive Oyl es humana y protagonista de sus propias historias.
-- https://kingfeatures.com/2021/08/just-call-me-olive-king-features-fresh-and-modern-take-on-olive-oyl-introduces-fans-to-a-more-dynamic-version-of-the-classic-heroine/
-- Pink Panther es el protagonista de una serie de cortos animados.
-- https://s25.q4cdn.com/634282354/files/doc_news/Owens-Corning-Marks-40-Years-With-MGMs-Pink-Panther-2020.pdf
-- Saber es un espíritu heroico invocado como Servant de la clase Saber.
-- https://www.fatestaynightusa.com/1st/story-chara/chara.html
-- Sam Fisher es el protagonista humano de Splinter Cell.
-- https://www.ubisoft.com/en-us/company/about-us/our-brands/tom-clancy-s-splinter-cell
-- Toni Kroos es adulto y exjugador profesional de fútbol.
-- https://www.realmadrid.com/es-ES/el-club/historia/leyendas-futbol/toni-kroos

BEGIN;

INSERT INTO entidad_atributo (atributo_id, entidad_id)
VALUES
    -- Ace Ventura: humano; ya consta como adulto, detective y protagonista.
    (4, 864),

    -- Agent 47: humano, adulto y protagonista.
    (4, 865),
    (13, 865),
    (31, 865),

    -- Aloy: adulta, heroína y combatiente; ya consta como humana y protagonista.
    (13, 868),
    (34, 868),
    (38, 868),

    -- Apocalypse: poderes, liderazgo e inmortalidad.
    (36, 872),
    (39, 872),
    (103, 872),

    -- Betty Boop: adulta y protagonista.
    (13, 873),
    (31, 873),

    -- Don Gato: antropomórfico, parlante, líder y protagonista.
    (1527, 893),
    (3257, 893),
    (39, 893),
    (31, 893),

    -- Papá Pitufo: adulto, líder y usuario de magia.
    (13, 938),
    (39, 938),
    (37, 938),

    -- Marcus Fenix: humano, adulto, protagonista y líder.
    (4, 941),
    (13, 941),
    (31, 941),
    (39, 941),

    -- Olive Oyl: humana, adulta y protagonista.
    (4, 954),
    (13, 954),
    (31, 954),

    -- Pink Panther: protagonista de sus cortos.
    (31, 955),

    -- Saber: espíritu heroico y guerrera.
    (6, 967),
    (38, 967),

    -- Sam Fisher: humano, adulto y protagonista.
    (4, 970),
    (13, 970),
    (31, 970),

    -- Toni Kroos: adulto; ya consta como futbolista y deportista.
    (13, 984)
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    relaciones_faltantes INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO relaciones_faltantes
    FROM (VALUES
        (4, 864),
        (4, 865), (13, 865), (31, 865),
        (13, 868), (34, 868), (38, 868),
        (36, 872), (39, 872), (103, 872),
        (13, 873), (31, 873),
        (1527, 893), (3257, 893), (39, 893), (31, 893),
        (13, 938), (39, 938), (37, 938),
        (4, 941), (13, 941), (31, 941), (39, 941),
        (4, 954), (13, 954), (31, 954),
        (31, 955),
        (6, 967), (38, 967),
        (4, 970), (13, 970), (31, 970),
        (13, 984)
    ) AS esperadas(atributo_id, entidad_id)
    WHERE NOT EXISTS (
        SELECT 1
        FROM entidad_atributo ea
        WHERE ea.atributo_id = esperadas.atributo_id
          AND ea.entidad_id = esperadas.entidad_id
    );

    IF relaciones_faltantes <> 0 THEN
        RAISE EXCEPTION
            'Auditoría 049 fallida: % relaciones nuevas faltantes',
            relaciones_faltantes;
    END IF;
END;
$$;

COMMIT;
