-- ============================================================
-- 017_negativas_personas_humanas.sql
-- Marca como FALSE el atributo es_animal_antropomorfico para perfiles
-- que están clasificados simultáneamente como persona real y humano.
--
-- El lote se calcula a partir del catálogo vigente, no de rangos de ID.
-- El análisis de las relaciones positivas encontró 1.200 perfiles que
-- cumplen ambas condiciones y ninguno con es_animal_antropomorfico=TRUE.
--
-- Seth queda excluido porque no tiene es_humano=TRUE.
-- Se valida cualquier conflicto previo antes de insertar.
-- No se crean triggers ni reglas permanentes.
-- ============================================================

BEGIN;
LOCK TABLE entidad_atributo IN SHARE ROW EXCLUSIVE MODE;

DO $$
DECLARE
    v_dominio_id SMALLINT;
    v_persona_id INT;
    v_humano_id INT;
    v_animal_antropomorfico_id INT;
    v_perfiles INT;
BEGIN
    SELECT id INTO v_dominio_id
    FROM dominios
    WHERE lower(nombre) = 'personajes';

    IF v_dominio_id IS NULL THEN
        RAISE EXCEPTION 'No existe el dominio Personajes.';
    END IF;

    SELECT id INTO v_persona_id
    FROM atributos
    WHERE dominio_id = v_dominio_id
      AND nombre = 'es_persona_real';

    SELECT id INTO v_humano_id
    FROM atributos
    WHERE dominio_id = v_dominio_id
      AND nombre = 'es_humano';

    SELECT id INTO v_animal_antropomorfico_id
    FROM atributos
    WHERE dominio_id = v_dominio_id
      AND nombre = 'es_animal_antropomorfico';

    IF v_persona_id IS NULL
       OR v_humano_id IS NULL
       OR v_animal_antropomorfico_id IS NULL THEN
        RAISE EXCEPTION
            'Faltan atributos necesarios para clasificar personas humanas no antropomórficas.';
    END IF;

    SELECT COUNT(DISTINCT persona.entidad_id)::INT
    INTO v_perfiles
    FROM entidad_atributo persona
    JOIN entidad_atributo humano
      ON humano.entidad_id = persona.entidad_id
     AND humano.atributo_id = v_humano_id
     AND humano.valor IS TRUE
    WHERE persona.atributo_id = v_persona_id
      AND persona.valor IS TRUE;

    IF v_perfiles < 300 THEN
        RAISE EXCEPTION
            'La tanda requiere al menos 300 personas reales humanas; se encontraron %.',
            v_perfiles;
    END IF;

    IF EXISTS (
        SELECT 1
        FROM entidad_atributo persona
        JOIN entidad_atributo humano
          ON humano.entidad_id = persona.entidad_id
         AND humano.atributo_id = v_humano_id
         AND humano.valor IS TRUE
        JOIN entidad_atributo antropomorfico
          ON antropomorfico.entidad_id = persona.entidad_id
         AND antropomorfico.atributo_id = v_animal_antropomorfico_id
         AND antropomorfico.valor IS TRUE
        WHERE persona.atributo_id = v_persona_id
          AND persona.valor IS TRUE
    ) THEN
        RAISE EXCEPTION
            'Hay perfiles reales y humanos marcados como animales antropomórficos. Revisa esos casos antes de continuar.';
    END IF;
END
$$;

CREATE TEMP TABLE lote_personas_humanas_no_antropomorficas (
    entidad_id INT PRIMARY KEY
) ON COMMIT DROP;

INSERT INTO lote_personas_humanas_no_antropomorficas (entidad_id)
SELECT DISTINCT persona.entidad_id
FROM entidad_atributo persona
JOIN atributos atributo_persona
  ON atributo_persona.id = persona.atributo_id
 AND atributo_persona.nombre = 'es_persona_real'
JOIN dominios dominio
  ON dominio.id = atributo_persona.dominio_id
 AND lower(dominio.nombre) = 'personajes'
JOIN entidad_atributo humano
  ON humano.entidad_id = persona.entidad_id
JOIN atributos atributo_humano
  ON atributo_humano.id = humano.atributo_id
 AND atributo_humano.dominio_id = atributo_persona.dominio_id
 AND atributo_humano.nombre = 'es_humano'
WHERE persona.valor IS TRUE
  AND humano.valor IS TRUE;

DO $$
DECLARE
    v_perfiles INT;
BEGIN
    SELECT COUNT(*)::INT
    INTO v_perfiles
    FROM lote_personas_humanas_no_antropomorficas;

    IF v_perfiles < 300 THEN
        RAISE EXCEPTION
            'La tabla temporal contiene solo % perfiles; se requieren al menos 300.',
            v_perfiles;
    END IF;
END
$$;

INSERT INTO entidad_atributo (atributo_id, entidad_id, valor)
SELECT atributo.id, lote.entidad_id, FALSE
FROM lote_personas_humanas_no_antropomorficas lote
JOIN atributos atributo
  ON atributo.nombre = 'es_animal_antropomorfico'
JOIN dominios dominio
  ON dominio.id = atributo.dominio_id
 AND lower(dominio.nombre) = 'personajes'
ON CONFLICT (atributo_id, entidad_id) DO NOTHING;

DO $$
DECLARE
    v_esperados INT;
    v_verificados INT;
BEGIN
    SELECT COUNT(*)::INT
    INTO v_esperados
    FROM lote_personas_humanas_no_antropomorficas;

    SELECT COUNT(DISTINCT lote.entidad_id)::INT
    INTO v_verificados
    FROM lote_personas_humanas_no_antropomorficas lote
    JOIN entidad_atributo ea
      ON ea.entidad_id = lote.entidad_id
    JOIN atributos atributo
      ON atributo.id = ea.atributo_id
     AND atributo.nombre = 'es_animal_antropomorfico'
    JOIN dominios dominio
      ON dominio.id = atributo.dominio_id
     AND lower(dominio.nombre) = 'personajes'
    WHERE ea.valor IS FALSE;

    IF v_verificados <> v_esperados THEN
        RAISE EXCEPTION
            'Verificación fallida: % de % perfiles tienen la negativa esperada.',
            v_verificados, v_esperados;
    END IF;

    RAISE NOTICE
        'Tanda completada: % personas reales humanas con es_animal_antropomorfico=FALSE.',
        v_verificados;
END
$$;

COMMIT;
