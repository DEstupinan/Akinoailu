# Convenciones del catálogo de atributos

Los atributos representan hechos independientes que el motor puede preguntar con una respuesta SÍ o NO.

## Claves

- Usar `snake_case`, español sin tildes y términos concretos.
- `es_...`: identidad, profesión, rol o clasificación.
- `tiene_...`: rasgo, ascendencia o característica.
- `usa_...` / `utiliza_...`: equipo, herramienta o arma.
- `aparece_en_...`: obra, serie, película, videojuego o franquicia.
- `nacio_en_...`: lugar o región de nacimiento.
- `ha_...`: logro, premio, participación o acción realizada.
- `juega_de_...`: posición deportiva.
- `ambientado_...`: género o contexto de la obra.
- Evitar claves vagas como `es_de_origen_...`, `vinculado_a_...` o `asociado_a_...` si no indican qué hecho se afirma.
- Una clave debe representar un único hecho; no mezclar profesión, obra y apariencia.

## Nacimiento, procedencia e identidad

Estos conceptos no son equivalentes:

- `nacio_en_...`: lugar exacto de nacimiento.
- `es_estadounidense`, `es_europeo`, `es_latinoamericano`, etc.: identidad o procedencia nacional/geográfica reconocida. No responde dónde nació.
- `tiene_origen_hispano`: raíces culturales o familiares hispanas.
- `tiene_ascendencia_africana`: ascendencia familiar; no significa que haya nacido en África.
- `nacio_en_europa`, `nacio_en_africa`, etc.: región donde nació, no identidad cultural.

Al revisar relaciones, no se debe inferir el lugar de nacimiento a partir de nacionalidad, ascendencia o identidad cultural.

## Redacción de preguntas

1. Empezar con una pregunta directa que admita SÍ o NO.
2. Preguntar una sola característica o relación.
3. Especificar el contexto si puede haber varias interpretaciones: apariencia, profesión, obra, lugar de nacimiento, nacionalidad o historia.
4. Evitar «está vinculado», «es de» o «es conocido» sin explicar el criterio.
5. En rasgos visuales, considerar la apariencia más conocida.
6. En profesiones y logros, aclarar si cuenta haber realizado la actividad en el pasado.
7. Usar títulos reconocibles y evitar abreviaturas ambiguas.
8. No crear dos preguntas que solo cambien sinónimos.

## Especie y apariencia humanoide

- `es_humano` pregunta si el personaje pertenece a la especie humana.
- `es_animal` clasifica personajes animales o representados principalmente como animales.
- `tiene_apariencia_humanoide` pregunta si su forma corporal visible es humana o humanoide, independientemente de la especie.
- Un alienígena, androide, deidad, monstruo o animal antropomórfico puede tener apariencia humanoide sin ser humano.
- Hablar, vestir ropa o tener comportamiento humano no basta por sí solo para marcar apariencia humanoide: se considera principalmente la forma corporal reconocible.
- No se infiere una categoría a partir de otra mediante triggers; las relaciones se añaden en revisiones puntuales y deben respetar los híbridos.

## Registro de relaciones negativas

- No se fija una cuota de valores `FALSE` por personaje. Se registran solo hechos comprobados y útiles para distinguir perfiles.
- No se infiere `es_adulto = FALSE` a partir de `es_menor = TRUE`, ni al revés: un personaje puede aparecer en distintas etapas de su vida.
- Las categorías de especie se revisan caso por caso. `es_humano` y `es_animal` no se tratan como opuestos universales: existen personajes antropomórficos, híbridos y transformaciones.
- Las parejas realmente excluyentes del catálogo se completan únicamente en los scripts de seed/migración documentados; no se crean triggers permanentes.
- Para entidades con `es_persona_real = TRUE`, es seguro registrar `es_robot = FALSE` y `es_alienigena = FALSE`. Para las que también tienen `es_humano = TRUE`, se registra `es_animal_antropomorfico = FALSE`. No se deduce automáticamente `es_deidad = FALSE` ni `es_ser_sobrenatural = FALSE`: una figura real puede también formar parte de una tradición religiosa o mitológica.

## Conceptos consolidados

Se conserva el ID canónico y se trasladan las relaciones del atributo duplicado. La migración se detiene si detecta un conflicto TRUE/FALSE.

| ID retirado | ID conservado | Concepto |
|---:|---:|---|
| 1528 | 75 | Detective / investigador |
| 1529 | 49 | Deportista |
| 3278 | 56 | Entrenador |
| 3235 | 62 | Dirección de cine o televisión |
| 1609 | 3039 | Producciones de Disney |
| 1612 | 3150 | Producciones de Pixar |
| 3109 | 26 | Obras literarias en formato de libro |

Se mantienen separados los conceptos relacionados pero distintos: por ejemplo, mitología y cuento folclórico, novela y libro, anime y una franquicia concreta.

## Antes de crear un atributo

1. Buscar palabras clave y sinónimos.
2. Leer las preguntas de atributos relacionados, no solo las claves.
3. Comprobar si el concepto ya está cubierto por un atributo general o específico.
4. Verificar que la nueva pregunta no sea una reformulación de otra.
5. Crear una clave nueva solo si aporta una distinción útil para separar personajes.
