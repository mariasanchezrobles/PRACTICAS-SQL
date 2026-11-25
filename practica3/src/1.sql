-- ============================================================================
-- PRÁCTICA 3 - EJERCICIO 1
-- Título: Películas más populares de Estados Unidos (LIKE y ORDER BY DESC)
-- ============================================================================
--
-- QUÉ SOLICITA EL ENUNCIADO:
-- Repositorio: movies.
-- Mostrar en orden descendente por popularidad:
--   - id de la película (movie_id)
--   - título (title)
--   - popularidad (popularity)
--   - promedio de votaciones (vote_average)
--   - fecha de estreno (release_date)
--   - país de producción (production_countries)
-- Filtrar únicamente aquellas películas cuyo país de producción contenga la
-- palabra "United States".
--
-- CONCEPTO TEÓRICO UTILIZADO:
-- - Filtrado parcial de texto con LIKE '%...%'.
-- - Ordenación de resultados con ORDER BY campo DESC (descendente, de mayor
--   a menor), visto en "Sintaxis Order By".
--
-- EXPLICACIÓN DE LA CONSULTA:
-- - SELECT movie_id, title, popularity, vote_average, release_date,
--   production_countries: selecciona exactamente las 6 columnas solicitadas.
-- - WHERE LOWER(production_countries) LIKE '%united states%': busca la
--   subcadena "United States" dentro del campo de país de producción (por si
--   aparece como "United States of America" o junto a otros países en
--   coproducciones).
-- - ORDER BY popularity DESC: ordena las filas de mayor a menor popularidad,
--   dejando arriba las películas más populares.
--
-- POR QUÉ SE UTILIZA ESTA ESTRUCTURA:
-- - El enunciado dice "contenga la palabra", por lo que usar '=' fallaría si
--   el valor es 'United States of America' o 'New Zealand, United States...'.
--   Por eso se utiliza LIKE '%...%' en lugar de '='.
-- ============================================================================

SELECT
    movie_id,
    title,
    popularity,
    vote_average,
    release_date,
    production_countries
FROM movies
WHERE LOWER(production_countries) LIKE '%united states%'
ORDER BY popularity DESC;
