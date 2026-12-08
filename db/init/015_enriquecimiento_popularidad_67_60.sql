-- ===== 029_auditoria_calidad_y_popularidad_67.sql =====

-- ============================================================
-- 029_auditoria_calidad_y_popularidad_67.sql
-- Auditoría de cobertura para perfiles seleccionados de popularidad 67.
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


-- ===== 030_auditoria_calidad_y_popularidad_66.sql =====

-- ============================================================
-- 030_auditoria_calidad_y_popularidad_66.sql
-- Auditoría de cobertura para perfiles seleccionados de popularidad 66.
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


-- ===== 031_auditoria_calidad_y_popularidad_65.sql =====

-- ============================================================
-- 031_auditoria_calidad_y_popularidad_65.sql
-- Auditoría de cobertura para perfiles seleccionados de popularidad 65.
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


-- ===== 032_auditoria_calidad_y_popularidad_64.sql =====

-- ============================================================
-- 032_auditoria_calidad_y_popularidad_64.sql
-- Auditoría de cobertura para perfiles seleccionados de popularidad 64.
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


-- ===== 033_auditoria_calidad_y_popularidad_63.sql =====

-- ============================================================
-- 033_auditoria_calidad_y_popularidad_63.sql
-- Auditoría de cobertura para perfiles seleccionados de popularidad 63.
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


-- ===== 034_auditoria_calidad_y_popularidad_62.sql =====

-- ============================================================
-- 034_auditoria_calidad_y_popularidad_62.sql
-- Auditoría de cobertura para perfiles seleccionados de popularidad 62.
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


-- ===== 035_auditoria_calidad_y_popularidad_61.sql =====

-- ============================================================
-- 035_auditoria_calidad_y_popularidad_61.sql
-- Auditoría de cobertura para perfiles seleccionados de popularidad 61.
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


-- ===== 036_auditoria_calidad_y_popularidad_60.sql =====

-- ============================================================
-- 036_auditoria_calidad_y_popularidad_60.sql
-- Auditoría de cobertura para perfiles seleccionados de popularidad 60.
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
