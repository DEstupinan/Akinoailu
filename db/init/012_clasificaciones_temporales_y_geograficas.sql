-- ============================================================
-- 012_clasificaciones_temporales_y_geograficas.sql
-- Completa negativas de atributos categóricos excluyentes.
--
-- Familias:
-- 1. Siglo de nacimiento: si hay exactamente un siglo TRUE, los demás
--    siglos disponibles se registran como FALSE.
-- 2. País de nacimiento: si hay exactamente un país TRUE, los demás
--    países del catálogo se registran como FALSE.
--
-- No se generan valores cuando la entidad no tiene un dato positivo único.
-- Puerto Rico se considera en la detección de conflictos, pero no se usa
-- para inferir países negativos por la ambigüedad de su relación territorial.
-- Los lugares concretos (ciudades) y las regiones no forman parte del grupo.
--
-- Este archivo se ejecuta solamente en el seed inicial o mediante migración.
-- No crea triggers ni reglas permanentes de escritura.
-- ============================================================

BEGIN;

DO $$
DECLARE
    v_dominio_id SMALLINT;
    v_conflictos_siglo INT;
    v_conflictos_pais INT;
    v_insertadas_siglo INT;
    v_insertadas_pais INT;
    v_conflictos_ciudad INT;
    v_insertadas_ciudad INT;
BEGIN
    SELECT id
    INTO v_dominio_id
    FROM dominios
    WHERE nombre = 'Personajes';

    IF v_dominio_id IS NULL THEN
        RAISE EXCEPTION 'No existe el dominio Personajes.';
    END IF;

    -- Comprobar que los atributos de siglo son mutuamente excluyentes
    -- dentro del catálogo de siglos actualmente disponible.
    SELECT COUNT(*)
    INTO v_conflictos_siglo
    FROM (
        SELECT ea.entidad_id
        FROM entidad_atributo ea
        JOIN atributos a ON a.id = ea.atributo_id
        JOIN entidades e ON e.id = ea.entidad_id
        WHERE e.dominio_id = v_dominio_id
          AND a.dominio_id = v_dominio_id
          AND a.nombre LIKE 'nacio_en_siglo_%'
          AND ea.valor IS TRUE
        GROUP BY ea.entidad_id
        HAVING COUNT(*) > 1
    ) conflictos;

    IF v_conflictos_siglo > 0 THEN
        RAISE EXCEPTION
            'Hay % entidades con más de un siglo de nacimiento positivo. Corrige esos perfiles antes de generar negativas.',
            v_conflictos_siglo;
    END IF;

    -- Una única afirmación positiva permite negar los demás siglos disponibles.
    INSERT INTO entidad_atributo (atributo_id, entidad_id, valor)
    SELECT destino.id, conocido.entidad_id, FALSE
    FROM entidad_atributo conocido
    JOIN atributos origen
      ON origen.id = conocido.atributo_id
     AND origen.dominio_id = v_dominio_id
     AND origen.nombre LIKE 'nacio_en_siglo_%'
    JOIN entidades e
      ON e.id = conocido.entidad_id
     AND e.dominio_id = v_dominio_id
    CROSS JOIN atributos destino
    WHERE conocido.valor IS TRUE
      AND destino.dominio_id = v_dominio_id
      AND destino.nombre LIKE 'nacio_en_siglo_%'
      AND destino.id <> conocido.atributo_id
      AND NOT EXISTS (
          SELECT 1
          FROM entidad_atributo existente
          WHERE existente.atributo_id = destino.id
            AND existente.entidad_id = conocido.entidad_id
      )
    ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

    GET DIAGNOSTICS v_insertadas_siglo = ROW_COUNT;

    -- Detectar inconsistencias de país, incluyendo Puerto Rico, para no
    -- inferir negativas desde entidades con más de un país positivo.
    SELECT COUNT(*)
    INTO v_conflictos_pais
    FROM (
        SELECT ea.entidad_id
        FROM entidad_atributo ea
        JOIN atributos a ON a.id = ea.atributo_id
        JOIN entidades e ON e.id = ea.entidad_id
        WHERE e.dominio_id = v_dominio_id
          AND a.dominio_id = v_dominio_id
          AND a.nombre IN (
            'nacio_en_estados_unidos',
            'nacio_en_reino_unido',
            'nacio_en_francia',
            'nacio_en_alemania',
            'nacio_en_italia',
            'nacio_en_india',
            'nacio_en_rusia',
            'nacio_en_espana',
            'nacio_en_canada',
            'nacio_en_grecia',
            'nacio_en_china',
            'nacio_en_polonia',
            'nacio_en_japon',
            'nacio_en_australia',
            'nacio_en_brasil',
            'nacio_en_mexico',
            'nacio_en_argentina',
            'nacio_en_cuba',
            'nacio_en_corea_del_sur',
            'nacio_en_paises_bajos',
            'nacio_en_irlanda',
            'nacio_en_austria',
            'nacio_en_belgica',
            'nacio_en_bulgaria',
            'nacio_en_colombia',
            'nacio_en_israel',
            'nacio_en_panama',
            'nacio_en_portugal',
            'nacio_en_republica_checa',
            'nacio_en_sudafrica',
            'nacio_en_suecia',
            'nacio_en_suiza',
            'nacio_en_tunez',
            'nacio_en_turquia',
            'nacio_en_ucrania',
            'nacio_en_venezuela',
            'nacio_en_el_salvador',
            'nacio_en_nepal',
            'nacio_en_puerto_rico'
          )
          AND ea.valor IS TRUE
        GROUP BY ea.entidad_id
        HAVING COUNT(*) > 1
    ) conflictos;

    RAISE NOTICE
        'Se omiten % entidades con más de un país de nacimiento registrado.',
        v_conflictos_pais;

    -- Solo se completa cuando existe exactamente un país positivo y no es
    -- Puerto Rico. Se excluyen ciudades y regiones, que son clasificaciones
    -- jerárquicas o solapadas, no alternativas del mismo nivel.
    WITH atributos_control AS (
        SELECT id, nombre
        FROM atributos
        WHERE dominio_id = v_dominio_id
          AND nombre IN (
            'nacio_en_estados_unidos',
            'nacio_en_reino_unido',
            'nacio_en_francia',
            'nacio_en_alemania',
            'nacio_en_italia',
            'nacio_en_india',
            'nacio_en_rusia',
            'nacio_en_espana',
            'nacio_en_canada',
            'nacio_en_grecia',
            'nacio_en_china',
            'nacio_en_polonia',
            'nacio_en_japon',
            'nacio_en_australia',
            'nacio_en_brasil',
            'nacio_en_mexico',
            'nacio_en_argentina',
            'nacio_en_cuba',
            'nacio_en_corea_del_sur',
            'nacio_en_paises_bajos',
            'nacio_en_irlanda',
            'nacio_en_austria',
            'nacio_en_belgica',
            'nacio_en_bulgaria',
            'nacio_en_colombia',
            'nacio_en_israel',
            'nacio_en_panama',
            'nacio_en_portugal',
            'nacio_en_republica_checa',
            'nacio_en_sudafrica',
            'nacio_en_suecia',
            'nacio_en_suiza',
            'nacio_en_tunez',
            'nacio_en_turquia',
            'nacio_en_ucrania',
            'nacio_en_venezuela',
            'nacio_en_el_salvador',
            'nacio_en_nepal',
            'nacio_en_puerto_rico'
          )
    ),
    atributos_destino AS (
        SELECT id
        FROM atributos
        WHERE dominio_id = v_dominio_id
          AND nombre IN (
            'nacio_en_estados_unidos',
            'nacio_en_reino_unido',
            'nacio_en_francia',
            'nacio_en_alemania',
            'nacio_en_italia',
            'nacio_en_india',
            'nacio_en_rusia',
            'nacio_en_espana',
            'nacio_en_canada',
            'nacio_en_grecia',
            'nacio_en_china',
            'nacio_en_polonia',
            'nacio_en_japon',
            'nacio_en_australia',
            'nacio_en_brasil',
            'nacio_en_mexico',
            'nacio_en_argentina',
            'nacio_en_cuba',
            'nacio_en_corea_del_sur',
            'nacio_en_paises_bajos',
            'nacio_en_irlanda',
            'nacio_en_austria',
            'nacio_en_belgica',
            'nacio_en_bulgaria',
            'nacio_en_colombia',
            'nacio_en_israel',
            'nacio_en_panama',
            'nacio_en_portugal',
            'nacio_en_republica_checa',
            'nacio_en_sudafrica',
            'nacio_en_suecia',
            'nacio_en_suiza',
            'nacio_en_tunez',
            'nacio_en_turquia',
            'nacio_en_ucrania',
            'nacio_en_venezuela',
            'nacio_en_el_salvador',
            'nacio_en_nepal'
          )
    ),
    positivos AS (
        SELECT ea.entidad_id, ac.id AS atributo_id, ac.nombre
        FROM entidad_atributo ea
        JOIN atributos_control ac ON ac.id = ea.atributo_id
        JOIN entidades e ON e.id = ea.entidad_id
        WHERE e.dominio_id = v_dominio_id
          AND ea.valor IS TRUE
    ),
    positivos_unicos AS (
        SELECT entidad_id, MIN(atributo_id) AS atributo_id, MIN(nombre) AS nombre
        FROM positivos
        GROUP BY entidad_id
        HAVING COUNT(*) = 1
    )
    INSERT INTO entidad_atributo (atributo_id, entidad_id, valor)
    SELECT destino.id, unico.entidad_id, FALSE
    FROM positivos_unicos unico
    CROSS JOIN atributos_destino destino
    WHERE unico.nombre <> 'nacio_en_puerto_rico'
      AND destino.id <> unico.atributo_id
      AND NOT EXISTS (
          SELECT 1
          FROM entidad_atributo existente
          WHERE existente.atributo_id = destino.id
            AND existente.entidad_id = unico.entidad_id
      )
    ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

    GET DIAGNOSTICS v_insertadas_pais = ROW_COUNT;

    RAISE NOTICE
        'Clasificaciones de nacimiento: % negativas por siglo y % negativas por país.',
        v_insertadas_siglo,
        v_insertadas_pais;
    -- Las ciudades son excluyentes entre sí, pero no se mezclan con
    -- países ni regiones: una entidad puede tener ambas clasificaciones.
    SELECT COUNT(*)
    INTO v_conflictos_ciudad
    FROM (
        SELECT ea.entidad_id
        FROM entidad_atributo ea
        JOIN atributos a ON a.id = ea.atributo_id
        JOIN entidades e ON e.id = ea.entidad_id
        WHERE e.dominio_id = v_dominio_id
          AND a.dominio_id = v_dominio_id
          AND a.nombre IN (
            'nacio_en_knoxville', 'nacio_en_houston', 'nacio_en_nashua',
            'nacio_en_rio_piedras', 'nacio_en_quilmes', 'nacio_en_bayamon',
            'nacio_en_chipiona', 'nacio_en_guanajuato', 'nacio_en_hermosillo'
          )
          AND ea.valor IS TRUE
        GROUP BY ea.entidad_id
        HAVING COUNT(*) > 1
    ) conflictos;

    IF v_conflictos_ciudad > 0 THEN
        RAISE EXCEPTION
            'Hay % entidades con más de una ciudad de nacimiento positiva.',
            v_conflictos_ciudad;
    END IF;

    -- Una ciudad positiva niega las demás ciudades de este catálogo.
    -- No se infiere el país o la región, que pueden coexistir con la ciudad.
    WITH ciudades AS (
        SELECT id
        FROM atributos
        WHERE dominio_id = v_dominio_id
          AND nombre IN (
            'nacio_en_knoxville', 'nacio_en_houston', 'nacio_en_nashua',
            'nacio_en_rio_piedras', 'nacio_en_quilmes', 'nacio_en_bayamon',
            'nacio_en_chipiona', 'nacio_en_guanajuato', 'nacio_en_hermosillo'
          )
    ),
    ciudades_conocidas AS (
        SELECT ea.entidad_id, ea.atributo_id
        FROM entidad_atributo ea
        JOIN ciudades c ON c.id = ea.atributo_id
        JOIN entidades e ON e.id = ea.entidad_id
        WHERE e.dominio_id = v_dominio_id
          AND ea.valor IS TRUE
    )
    INSERT INTO entidad_atributo (atributo_id, entidad_id, valor)
    SELECT destino.id, conocida.entidad_id, FALSE
    FROM ciudades_conocidas conocida
    CROSS JOIN ciudades destino
    WHERE destino.id <> conocida.atributo_id
      AND NOT EXISTS (
          SELECT 1
          FROM entidad_atributo existente
          WHERE existente.atributo_id = destino.id
            AND existente.entidad_id = conocida.entidad_id
      )
    ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

    GET DIAGNOSTICS v_insertadas_ciudad = ROW_COUNT;

    RAISE NOTICE 'Se añadieron % negativas de ciudad de nacimiento.',
        v_insertadas_ciudad;
END
$$;

COMMIT;
