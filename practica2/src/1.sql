-- ============================================================================
-- PRÁCTICA 2 - EJERCICIO 1
-- Título: Películas consideradas un fracaso (SELECT, WHERE y operadores lógicos)
-- ============================================================================
--
-- QUÉ SOLICITA EL ENUNCIADO:
-- Repositorio: movies.
-- Mostrar el nombre (title), los beneficios (revenue) y el presupuesto (budget)
-- de las películas que se consideran un fracaso: es decir, aquellas que SÍ
-- fueron lanzadas y cuyos beneficios no llegaron a ser superiores al presupuesto.
--
-- CONCEPTO TEÓRICO UTILIZADO:
-- - Consulta DML SELECT ... FROM ... WHERE ...
-- - Operadores de comparación (=, <=) y operador lógico AND.
--
-- EXPLICACIÓN DE LA CONSULTA:
-- - SELECT title, revenue, budget: selecciona únicamente las tres columnas
--   que pide el enunciado (nombre, beneficios y presupuesto).
-- - FROM movies: indica la tabla sobre la que consultamos.
-- - WHERE movie_status = 'Released': filtra las películas que ya fueron
--   lanzadas/estrenadas (descarta 'Rumored' o 'Post Production', que tienen 0
--   beneficios simplemente porque aún no se estrenaron).
-- - AND revenue <= budget: exige que los beneficios NO sean superiores al
--   presupuesto (es decir, menores o iguales).
--
-- POR QUÉ SE UTILIZA ESTA ESTRUCTURA:
-- - Es la forma más directa y clara de combinar dos condiciones que deben
--   cumplirse a la vez (AND). También sería equivalente escribir
--   NOT (revenue > budget).
-- ============================================================================

SELECT
    title,
    revenue,
    budget
FROM movies
WHERE movie_status = 'Released'
  AND revenue <= budget;
