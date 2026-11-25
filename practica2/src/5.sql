-- ============================================================================
-- PRÁCTICA 2 - EJERCICIO 5
-- Título: Películas bien valoradas de temática religiosa ("god")
-- ============================================================================
--
-- QUÉ SOLICITA EL ENUNCIADO:
-- Repositorio: movies.
-- Mostrar el nombre (title), el promedio de votación (vote_average) y el
-- resumen (overview) de las películas que tengan un promedio de votación
-- superior a 7 y contengan la palabra "god" en el resumen (incluyendo "GOD"
-- o "God").
--
-- CONCEPTO TEÓRICO UTILIZADO:
-- - Operadores lógicos (AND) y de comparación (>).
-- - Funciones de texto: LOWER() combinada con LIKE '%...%'.
--
-- EXPLICACIÓN DE LA CONSULTA:
-- - SELECT title, vote_average, overview: muestra las columnas solicitadas.
-- - WHERE vote_average > 7: filtra películas con nota estrictamente mayor a 7.
-- - AND LOWER(overview) LIKE '%god%': convierte el resumen a minúsculas y
--   comprueba que contenga el texto 'god', capturando 'god', 'God' y 'GOD'.
--
-- POR QUÉ SE UTILIZA ESTA ESTRUCTURA:
-- - Combinar LOWER() con LIKE es la técnica vista en clase para búsquedas de
--   texto sin importar si el texto original está en mayúsculas o minúsculas.
-- ============================================================================

SELECT
    title,
    vote_average,
    overview
FROM movies
WHERE vote_average > 7
  AND LOWER(overview) LIKE '%god%';
