# Inicialización de la base de datos

Los scripts de esta carpeta se ejecutan automáticamente por orden alfabético al crear un volumen PostgreSQL vacío.

## Orden de carga

1. `001_esquema_akinoailu_actualizado.sql`: estructura, claves e índices.
2. `002_entidades.sql`: catálogo de entidades.
3. `003_atributos.sql`: catálogo normalizado de atributos y preguntas.
4. `004` a `010`: relaciones organizadas por temática.
5. `011_relaciones_08_otros.sql`: relaciones complementarias y enriquecimiento de personajes.
6. `012_finalizar_catalogo.sql`: normalización final, comprobaciones y sincronización de secuencias.
7. `013_enriquecimiento_popularidad_90_89.sql`: segunda auditoría de omisiones en perfiles de alta popularidad.
8. `014_enriquecimiento_popularidad_88_85.sql`: tercera auditoría focalizada en personajes con popularidad 88–85.
9. `015_enriquecimiento_popularidad_84_80.sql`: cuarta auditoría de cobertura para personajes con popularidad 84–80.
10. `016_auditoria_calidad_y_popularidad_79.sql`: correcciones de relaciones erróneas/redundantes en perfiles ya revisados y enriquecimiento de personajes con popularidad 79.
11. `017_auditoria_calidad_y_popularidad_79.sql`: depuración de datos no sustentados y redundancias geográficas/temporales, más atributos distintivos de personajes con popularidad 79.

Los enriquecimientos que antes estaban separados en tres archivos se integraron en el módulo complementario. Las normalizaciones que antes se ejecutaban como parches se consolidaron en el paso final. Se preservan los IDs de las entidades y atributos que siguen vigentes.

## Criterios de datos

- Relación presente = Sí; ausencia de relación = No.
- Solo se incorporan relaciones afirmativas respaldadas; no se inventan respuestas negativas.
- Las inserciones de relaciones son idempotentes mediante `ON CONFLICT DO NOTHING`.
- La secuencia se sincroniza una sola vez, al terminar la carga.
- El objetivo de enriquecimiento es un mínimo práctico de 10 relaciones útiles por personaje y, además, suficientes rasgos distintivos para separarlo de personajes similares. No se fuerza una cuota cuando no hay información verificable.

**Importante:** PostgreSQL solo ejecuta `docker-entrypoint-initdb.d` cuando el volumen está vacío. Para aplicar esta versión de inicialización, recrea el volumen si no necesitas conservar sus datos.

12. `018_auditoria_calidad_y_popularidad_78.sql`: corrige datos de nacimiento y profesión, elimina solapamientos de género musical y enriquece perfiles de popularidad 78.
13. `019_auditoria_calidad_y_popularidad_77.sql`: corrige una clasificación geográfica errónea, elimina solapamientos y completa atributos de personajes, animatrónicos y músicos con popularidad 77.
14. `020_auditoria_calidad_y_popularidad_76.sql`: corrige orígenes falsos, edades no sustentadas y clasificaciones redundantes; completa perfiles de anime, Disney, cine y música con popularidad 76.
15. `021_auditoria_redundancias_popularidad_75.sql`: elimina preguntas geográficas y temporales redundantes en perfiles de popularidad 75 y corrige la clasificación histórica de Cleopatra y Julio César.
16. `022_auditoria_calidad_y_popularidad_74.sql`: depura redundancias de nacimiento, corrige la clasificación de Pancho Villa y añade relaciones de profesión, especie, poderes y habilidades a perfiles de popularidad 74.
17. `023_auditoria_calidad_y_popularidad_73.sql`: completa habilidades y clasificaciones faltantes, corrige relaciones de especie y añade datos de nacimiento verificados en perfiles de popularidad 73.
18. `024_auditoria_calidad_y_popularidad_72.sql`: corrige redundancias geográficas, depura atributos inadecuados y completa especie, identidad y profesión en personajes de popularidad 72.
19. `025_auditoria_calidad_y_popularidad_71.sql`: completa rasgos de especie, edad, identidad, protagonismo, habilidades y poderes de perfiles con popularidad 71.

20. `026_auditoria_calidad_y_popularidad_70.sql`: completa rasgos de identidad, edad, protagonismo, habilidades y naturaleza en perfiles seleccionados de popularidad 70.

21. `027_auditoria_calidad_y_popularidad_69.sql`: completa identidad, edad, protagonismo, habilidades y poderes en perfiles seleccionados de popularidad 69.

22. `028_auditoria_calidad_y_popularidad_68.sql`: completa identidad, realeza, liderazgo, deporte, protagonismo y habilidades de perfiles seleccionados de popularidad 68.

23. `029_auditoria_calidad_y_popularidad_67.sql`: completa naturaleza, edad, protagonismo, poderes, magia, combate y capacidades intelectuales en perfiles seleccionados de popularidad 67.

24. `030_auditoria_calidad_y_popularidad_66.sql`: completa especie, edad, habilidades, deporte y trayectoria artística en perfiles seleccionados de popularidad 66.

25. `031_auditoria_calidad_y_popularidad_65.sql`: completa identidad, adultez, profesión militar, combate, equipo y composición musical en perfiles seleccionados de popularidad 65.

26. `032_auditoria_calidad_y_popularidad_64.sql`: completa liderazgo, combate, armas, especie, capacidades y naturaleza en perfiles seleccionados de popularidad 64.

27. `033_auditoria_calidad_y_popularidad_63.sql`: completa especie, edad, liderazgo, poderes, protagonismo y capacidades distintivas en perfiles seleccionados de popularidad 63.

28. `034_auditoria_calidad_y_popularidad_62.sql`: completa antropomorfismo, profesiones, liderazgo, magia, poderes y rasgos de no-muertos en perfiles seleccionados de popularidad 62.

29. `035_auditoria_calidad_y_popularidad_61.sql`: completa profesiones creativas, edad, escolaridad, deporte, poderes e identidad secreta en perfiles seleccionados de popularidad 61.

30. `036_auditoria_calidad_y_popularidad_60.sql`: completa edad, identidad, protagonismo, poderes y rasgos de combate en perfiles seleccionados de popularidad 60.

31. `037_auditoria_calidad_y_popularidad_59.sql`: completa identidad, edad, capacidades distintivas y rasgos narrativos en perfiles seleccionados de popularidad 59.

32. `038_auditoria_calidad_y_popularidad_58.sql`: completa identidad, edad, protagonismo, profesiones, liderazgo, habilidades y poderes en perfiles seleccionados de popularidad 58.

33. `039_auditoria_calidad_y_popularidad_57.sql`: completa protagonismo, edad, liderazgo, rasgos de antagonismo, habilidades y profesiones en perfiles seleccionados de popularidad 57.

34. `040_auditoria_calidad_y_popularidad_56.sql`: completa profesiones, edad, escolaridad, capacidades y perfiles creativos en personajes seleccionados de popularidad 56.

35. `041_auditoria_calidad_y_popularidad_55.sql`: completa edad, liderazgo, capacidades narrativas y rasgos folclóricos en perfiles seleccionados de popularidad 55.

36. `042_auditoria_calidad_y_popularidad_54.sql`: completa rasgos de edad, liderazgo, naturaleza folclórica y trayectoria en perfiles seleccionados de popularidad 54.

37. `043_auditoria_calidad_y_popularidad_53.sql`: completa edad, liderazgo, profesiones y antagonismo en perfiles seleccionados de popularidad 53.

38. `044_auditoria_calidad_y_popularidad_52.sql`: completa edad, liderazgo, composición musical, danza, actuación, entrenamiento y transformaciones en perfiles seleccionados de popularidad 52.

39. `045_auditoria_calidad_y_popularidad_51.sql`: completa edad, antagonismo y trayectoria como entrenador en perfiles seleccionados de popularidad 51.

40. `046_auditoria_calidad_y_popularidad_50.sql`: completa identidad, edad, profesión, protagonismo, antagonismo y equipo en perfiles seleccionados de popularidad 50; cierra el recorrido 71–50.

41. `047_auditoria_cobertura_global_71_70.sql`: segundo barrido de perfiles con menor cobertura en los niveles 71 y 70; completa identidad, edad, protagonismo, liderazgo, familia y capacidades.

42. `048_auditoria_cobertura_global_69_68.sql`: segundo barrido de perfiles con menor cobertura en los niveles 69 y 68; completa identidad, edad, protagonismo, liderazgo, naturaleza y capacidades.

43. `049_auditoria_cobertura_global_70.sql`: completa perfiles restantes de baja cobertura en popularidad 70, priorizando identidad, edad, protagonismo, poderes y liderazgo.
