-- ===== 045_auditoria_calidad_y_popularidad_51.sql =====

-- ============================================================
-- 045_auditoria_calidad_y_popularidad_51.sql
-- Auditoría de cobertura para perfiles seleccionados de popularidad 51.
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


-- ===== 046_auditoria_calidad_y_popularidad_50.sql =====

-- ============================================================
-- 046_auditoria_calidad_y_popularidad_50.sql
-- Auditoría de cobertura para perfiles seleccionados de popularidad 50.
-- Cierra el recorrido de popularidad 71–50.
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
-- Barrido complementario de perfiles con menor cobertura en popularidad 71–70.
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
-- Barrido complementario de perfiles con menor cobertura en popularidad 69–68.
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
-- Barrido final de perfiles restantes con baja cobertura en popularidad 70.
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
