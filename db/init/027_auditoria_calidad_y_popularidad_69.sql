-- ============================================================
-- 027_auditoria_calidad_y_popularidad_69.sql
-- Auditoría de cobertura para perfiles seleccionados de popularidad 69.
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
