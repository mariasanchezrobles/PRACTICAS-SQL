-- ============================================================================
-- PRÁCTICA 2 - EJERCICIO 3
-- Título: Valoración de películas largas (> 2 horas)
-- ============================================================================
--
-- QUÉ SOLICITA EL ENUNCIADO:
-- Repositorio: movies.
-- Se necesita saber si las películas largas llegan a tener buena valoración.
-- Seleccionar el nombre (title), la duración (runtime) y el promedio de
-- votación (vote_average) de las películas que duran más de 2 horas.
--
-- CONCEPTO TEÓRICO UTILIZADO:
-- - DML SELECT con filtro numérico en WHERE usando el operador mayor que (>).
--
-- EXPLICACIÓN DE LA CONSULTA:
-- - SELECT title, runtime, vote_average: muestra las columnas solicitadas.
-- - WHERE runtime > 120: la columna runtime almacena la duración en minutos
--   (como vimos en la diapositiva de BETWEEN: 100 a 120 minutos). Como 2 horas
--   equivalen a 120 minutos, "más de 2 horas" significa estrictamente > 120.
--
-- POR QUÉ SE UTILIZA ESTA ESTRUCTURA:
-- - Es una consulta SELECT estándar con una condición numérica simple. No se
--   usa >= porque el enunciado pide "más de 2 horas" (estrictamente mayor).
-- ============================================================================

SELECT
    title,
    runtime,
    vote_average
FROM movies
WHERE runtime > 120;
