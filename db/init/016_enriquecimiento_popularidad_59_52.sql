-- ===== 037_auditoria_calidad_y_popularidad_59.sql =====

-- ============================================================
-- 037_auditoria_calidad_y_popularidad_59.sql
-- Auditoría de cobertura para perfiles seleccionados de popularidad 59.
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


-- ===== 038_auditoria_calidad_y_popularidad_58.sql =====

-- ============================================================
-- 038_auditoria_calidad_y_popularidad_58.sql
-- Auditoría de cobertura para perfiles seleccionados de popularidad 58.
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


-- ===== 039_auditoria_calidad_y_popularidad_57.sql =====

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


-- ===== 040_auditoria_calidad_y_popularidad_56.sql =====

-- ============================================================
-- 040_auditoria_calidad_y_popularidad_56.sql
-- Auditoría de cobertura para perfiles seleccionados de popularidad 56.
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


-- ===== 041_auditoria_calidad_y_popularidad_55.sql =====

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


-- ===== 042_auditoria_calidad_y_popularidad_54.sql =====

-- ============================================================
-- 042_auditoria_calidad_y_popularidad_54.sql
-- Auditoría de cobertura para perfiles seleccionados de popularidad 54.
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


-- ===== 043_auditoria_calidad_y_popularidad_53.sql =====

-- ============================================================
-- 043_auditoria_calidad_y_popularidad_53.sql
-- Auditoría de cobertura para perfiles seleccionados de popularidad 53.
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


-- ===== 044_auditoria_calidad_y_popularidad_52.sql =====

-- ============================================================
-- 044_auditoria_calidad_y_popularidad_52.sql
-- Auditoría de cobertura para perfiles seleccionados de popularidad 52.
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
