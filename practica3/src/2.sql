-- ============================================================================
-- PRÁCTICA 3 - EJERCICIO 2
-- Título: Películas de EE. UU. con valoración <= 5 ordenadas por votos
-- ============================================================================
--
-- QUÉ SOLICITA EL ENUNCIADO:
-- Repositorio: movies.
-- Mostrar en orden descendente por la cantidad de votos (vote_count):
--   - id de la película (movie_id)
--   - título (title)
--   - popularidad (popularity)
--   - promedio de votación (vote_average)
--   - cantidad de votos (vote_count)
--   - país de producción (production_countries)
-- De todas aquellas películas cuyo país de producción contenga la palabra
-- "United States" y cuya valoración promedio sea menor o igual a 5.
--
-- CONCEPTO TEÓRICO UTILIZADO:
-- - Combinación de condiciones en WHERE con AND.
-- - Operador de comparación <= (o su equivalente con NOT: NOT vote_average > 5).
-- - Ordenación descendente con ORDER BY vote_count DESC.
--
-- EXPLICACIÓN DE LA CONSULTA:
-- - WHERE LOWER(production_countries) LIKE '%united states%': filtra las
--   películas producidas o coproducidas en Estados Unidos.
-- - AND vote_average <= 5: exige que la valoración media sea 5 o inferior.
-- - ORDER BY vote_count DESC: coloca primero las películas que más votos
--   recibieron dentro de ese grupo mal valorado.
--
-- POR QUÉ SE UTILIZA ESTA ESTRUCTURA:
-- - Como ambas condiciones deben cumplirse a la vez, se unen con AND.
--   El orden ORDER BY siempre va al final de la consulta, después del WHERE.
-- ============================================================================

SELECT
    movie_id,
    title,
    popularity,
    vote_average,
    vote_count,
    production_countries
FROM movies
WHERE LOWER(production_countries) LIKE '%united states%'
  AND vote_average <= 5
ORDER BY vote_count DESC;
