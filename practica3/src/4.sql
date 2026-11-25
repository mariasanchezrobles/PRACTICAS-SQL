-- ============================================================================
-- PRÁCTICA 3 - EJERCICIO 4
-- Título: Películas de Japón, China, India o Corea ordenadas por país y fecha
-- ============================================================================
--
-- QUÉ SOLICITA EL ENUNCIADO:
-- Repositorio: movies.
-- Mostrar el id (movie_id), el título (title), la fecha de estreno
-- (release_date), el promedio de votación (vote_average), la popularidad
-- (popularity) y el país de producción (production_countries) de las películas
-- cuyo país de producción contenga las palabras "Japan", "China", "India" o
-- "Korea", ordenadas ascendentemente por país de producción y por fecha de
-- estreno.
--
-- CONCEPTO TEÓRICO UTILIZADO:
-- - Operador lógico OR combinado con LIKE '%...%'.
-- - Ordenación por múltiples columnas: ORDER BY col1 ASC, col2 ASC
--   (visto en la segunda diapositiva de "Sintaxis Order By").
--
-- EXPLICACIÓN DE LA CONSULTA:
-- - WHERE ... OR ... OR ... OR ...: basta con que el país contenga al menos
--   una de esas cuatro palabras ('japan', 'china', 'india' o 'korea').
-- - ORDER BY production_countries ASC, release_date ASC: ordena primero
--   alfabéticamente por país (A -> Z) y, cuando dos películas coinciden en el
--   mismo país, las ordena cronológicamente de la más antigua a la más reciente.
--
-- POR QUÉ NO SE USA "IN" AQUÍ:
-- - El operador IN ('Japan', 'China', 'India', 'Korea') solo buscaría
--   coincidencias exactas y dejaría fuera valores como 'South Korea' o
--   coproducciones como 'China, Hong Kong'. Como el enunciado dice "contenga
--   las palabras", la solución correcta es encadenar LIKE con OR.
-- ============================================================================

SELECT
    movie_id,
    title,
    release_date,
    vote_average,
    popularity,
    production_countries
FROM movies
WHERE LOWER(production_countries) LIKE '%japan%'
   OR LOWER(production_countries) LIKE '%china%'
   OR LOWER(production_countries) LIKE '%india%'
   OR LOWER(production_countries) LIKE '%korea%'
ORDER BY production_countries ASC, release_date ASC;
