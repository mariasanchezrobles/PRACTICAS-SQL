-- ============================================================================
-- PRÁCTICA 2 - EJERCICIO 6
-- Título: Películas con muchas calificaciones pero mala puntuación
-- ============================================================================
--
-- QUÉ SOLICITA EL ENUNCIADO:
-- Repositorio: movies.
-- Mostrar el nombre (title), número de votaciones (vote_count), promedio de
-- votaciones (vote_average) y fecha de lanzamiento (release_date) de las
-- películas que han recibido más de 1000 calificaciones, pero cuyo promedio
-- no ha sido superior a 5.
--
-- CONCEPTO TEÓRICO UTILIZADO:
-- - DML SELECT con múltiples condiciones numéricas unidas por AND.
-- - Operadores de comparación: '>' ("más de 1000") y '<=' ("no superior a 5").
--
-- EXPLICACIÓN DE LA CONSULTA:
-- - SELECT title, vote_count, vote_average, release_date: selecciona las
--   cuatro columnas solicitadas.
-- - WHERE vote_count > 1000: exige más de 1000 votos.
-- - AND vote_average <= 5: "no ha sido superior a 5" equivale a menor o igual
--   que 5 (incluye el 5.0 y descarta valores como 5.1 o superiores).
--
-- POR QUÉ SE UTILIZA ESTA ESTRUCTURA:
-- - Traduce de forma exacta y literal los límites del enunciado usando AND,
--   porque ambas condiciones deben cumplirse simultáneamente.
-- ============================================================================

SELECT
    title,
    vote_count,
    vote_average,
    release_date
FROM movies
WHERE vote_count > 1000
  AND vote_average <= 5;
