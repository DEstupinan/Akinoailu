SELECT a.nombre AS atributo
FROM entidades e
JOIN entidad_atributo ea ON ea.entidad_id = e.id
JOIN atributos a ON a.id = ea.atributo_id
WHERE e.nombre = 'Pablo Picasso'
  AND ea.valor IS TRUE
ORDER BY a.nombre;