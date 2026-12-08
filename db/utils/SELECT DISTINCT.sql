SELECT DISTINCT
    e.nombre AS entidad,
    a.nombre AS atributo,
    a.pregunta
FROM entidades e
JOIN entidad_atributo ea
    ON ea.entidad_id = e.id
JOIN atributos a
    ON a.id = ea.atributo_id
WHERE e.nombre ILIKE 'Chimuelo (Cómo entrenar a tu dragón)'
ORDER BY a.nombre;