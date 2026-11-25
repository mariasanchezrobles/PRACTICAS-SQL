-- ============================================================================
-- PRÁCTICA 2 - EJERCICIO 7
-- Título: Películas populares sobre aliens
-- ============================================================================
--
-- QUÉ SOLICITA EL ENUNCIADO:
-- Repositorio: movies.
-- Mostrar el nombre (title), la popularidad (popularity), la fecha de estreno
-- (release_date) y el promedio de votación (vote_average) de las películas que
-- tengan una popularidad superior a 100 y contengan la palabra "alien" en el
-- resumen (overview), considerando mayúsculas.
--
-- CONCEPTO TEÓRICO UTILIZADO:
-- - Condición numérica con '>' combinada con condición de texto LOWER() + LIKE.
--
-- EXPLICACIÓN DE LA CONSULTA:
-- - SELECT title, popularity, release_date, vote_average: devuelve las cuatro
--   columnas pedidas.
-- - WHERE popularity > 100: filtra solo películas muy populares (> 100).
-- - AND LOWER(overview) LIKE '%alien%': busca "alien" sin importar si aparece
--   como "alien", "Alien" o "ALIEN".
--
-- POR QUÉ SE UTILIZA ESTA ESTRUCTURA:
-- - Reutiliza exactamente las herramientas vistas en los apuntes (SELECT,
--   WHERE, AND, LOWER y LIKE) manteniendo la consulta limpia y fácil de leer.
-- ============================================================================

SELECT
    title,
    popularity,
    release_date,
    vote_average
FROM movies
WHERE popularity > 100
  AND LOWER(overview) LIKE '%alien%';
