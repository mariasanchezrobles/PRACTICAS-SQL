-- ============================================================================
-- PRÁCTICA 2 - EJERCICIO 10
-- Título: Películas de una hora o menos excluyendo duración 0
-- ============================================================================
--
-- QUÉ SOLICITA EL ENUNCIADO:
-- Repositorio: movies.
-- Mostrar el nombre (title), la fecha de lanzamiento (release_date), la
-- duración (runtime) y el promedio de votación (vote_average) de las películas
-- que duren una hora o menos (<= 60 minutos), excluyendo aquellas que tienen
-- un 0 en el campo runtime (porque no se registró su duración).
--
-- CONCEPTO TEÓRICO UTILIZADO:
-- - Combinación de condiciones de rango en WHERE mediante el operador AND.
--
-- EXPLICACIÓN DE LA CONSULTA:
-- - SELECT title, release_date, runtime, vote_average: devuelve los 4 campos.
-- - WHERE runtime > 0: excluye las películas con runtime = 0 (y también
--   descarta posibles valores nulos o negativos).
-- - AND runtime <= 60: "una hora o menos" son 60 minutos o menos (incluye 60).
--
-- POR QUÉ SE UTILIZA ESTA ESTRUCTURA:
-- - Se usan dos condiciones simples con '>' y '<=' unidas por AND. (Nota: en
--   la Práctica 3 se ve el operador BETWEEN, con el que también podría
--   escribirse como: WHERE runtime BETWEEN 1 AND 60).
-- ============================================================================

SELECT
    title,
    release_date,
    runtime,
    vote_average
FROM movies
WHERE runtime > 0
  AND runtime <= 60;
