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
