-- Tema 4 | Consultas para tema4.sqlite. Ejecutar de una en una.

SELECT codigo_vuelo, salida, llegada
FROM vuelos
WHERE origen = 'Granada'
  AND destino = 'Madrid'
ORDER BY salida;

SELECT nombre, direccion
FROM pilotos;

SELECT titulo FROM pelicula
WHERE anio > 2000;

SELECT dni FROM alumno
WHERE grupo IN ('G-11', 'G-12');

SELECT v.codigo_vuelo, v.origen,
       v.destino, f.asientos
FROM vuelos AS v
JOIN flota AS f ON v.modelo = f.modelo
WHERE v.codigo_vuelo = '1257';

SELECT modelo FROM aviones_iberia
UNION
SELECT modelo FROM aviones_aireuropa;

SELECT origen, destino, modelo
FROM vuelos_manana
INTERSECT
SELECT origen, destino, modelo
FROM vuelos_tarde;

SELECT origen, destino, modelo
FROM vuelos_tarde
EXCEPT
SELECT origen, destino, modelo
FROM vuelos_manana
ORDER BY origen;

SELECT fabricante.nombre, producto.nombre
FROM fabricante, producto
WHERE fabricante.id = producto.id_fabricante
  AND producto.precio > 3;

SELECT f.nombre AS fabricante,
       p.nombre AS producto
FROM fabricante AS f
JOIN producto AS p
  ON f.id = p.id_fabricante
WHERE p.precio > 3;

SELECT codigo_vuelo, salida
FROM vuelos
WHERE origen = 'Granada'
  AND destino = 'Madrid'
ORDER BY salida;

SELECT v.codigo_vuelo, f.asientos
FROM vuelos AS v
JOIN flota AS f ON v.modelo = f.modelo
WHERE v.origen = 'Granada'
ORDER BY v.codigo_vuelo;

SELECT p.nombre, p.precio
FROM fabricante AS f
JOIN producto AS p
  ON f.id = p.id_fabricante
WHERE f.nombre = 'librero';

SELECT l.nombre, e.fechaLectura, e.opinion
FROM lector AS l
JOIN lee AS e ON l.idLector = e.id_lector
JOIN libro AS b ON b.idLibro = e.id_libro
WHERE b.titulo = 'El faro'
ORDER BY e.fechaLectura;
