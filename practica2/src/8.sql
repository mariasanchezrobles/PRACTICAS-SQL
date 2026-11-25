-- ============================================================================
-- PRÁCTICA 2 - EJERCICIO 8
-- Título: Valoración de películas antiguas (anteriores al 01.01.1980)
-- ============================================================================
--
-- QUÉ SOLICITA EL ENUNCIADO:
-- Repositorio: movies.
-- Conocer el nombre (title), el promedio de votación (vote_average) y la fecha
-- de estreno (release_date) de las películas estrenadas antes del 01.01.1980.
--
-- CONCEPTO TEÓRICO UTILIZADO:
-- - Operaciones y comparaciones con fechas (Date Operations / formato ISO
--   'YYYY-MM-DD').
--
-- EXPLICACIÓN DE LA CONSULTA:
-- - SELECT title, vote_average, release_date: muestra las columnas pedidas.
-- - WHERE release_date < '1980-01-01': compara la fecha de estreno con el
--   1 de enero de 1980. Al estar guardada en formato estándar ISO
--   ('YYYY-MM-DD HH:MM:SS' o 'YYYY-MM-DD'), el orden alfabético y el orden
--   cronológico coinciden exactamente, por lo que '<' funciona tanto en
--   SQLite como en MySQL.
-- - AND movie_status = 'Released': garantiza que contamos películas realmente
--   estrenadas (opcional si todas las anteriores a 1980 ya lo están).
--
-- NOTA SOBRE LOS APUNTES (MySQL):
-- - Si la fecha en otra tabla estuviera guardada como texto '01.01.1980', en
--   MySQL se convertiría antes con STR_TO_DATE('01.01.1980', '%d.%m.%Y').
-- - Como en SQL (y en nuestra tabla movies) las fechas se comparan en formato
--   ISO 'YYYY-MM-DD', escribir directamente '1980-01-01' es más limpio y
--   funciona en SQLite y MySQL sin errores.
-- ============================================================================

SELECT
    title,
    vote_average,
    release_date
FROM movies
WHERE release_date < '1980-01-01'
  AND movie_status = 'Released';
