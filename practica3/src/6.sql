-- ============================================================================
-- PRÁCTICA 3 - EJERCICIO 6
-- Título: Películas producidas o distribuidas en España (OR + LIKE)
-- ============================================================================
--
-- QUÉ SOLICITA EL ENUNCIADO:
-- Repositorio: movies.
-- Mostrar:
--   - título (title)
--   - país de producción (production_countries)
--   - idioma original (original_language)
--   - página web oficial (homepage)
--   - promedio de votación (vote_average)
-- De todas aquellas películas cuyo país de producción O nombre de compañía
-- productora contenga la palabra "España".
--
-- CONCEPTO TEÓRICO UTILIZADO:
-- - Operador lógico OR (basta con que se cumpla una de las dos condiciones).
-- - Búsqueda de subcadenas insensible a mayúsculas con LOWER() + LIKE '%...%'.
--
-- EXPLICACIÓN DE LA CONSULTA:
-- - SELECT title, production_countries, original_language, homepage,
--   vote_average: devuelve exactamente las 5 columnas requeridas.
-- - WHERE LOWER(production_countries) LIKE '%españa%': comprueba si aparece
--   "España" en el país de producción.
-- - OR LOWER(production_companies) LIKE '%españa%': o si aparece "España" en
--   el nombre de la compañía productora.
--
-- NOTA DIDÁCTICA:
-- - Respetamos literalmente la palabra "España" pedida en el enunciado.
--   (Si en un dataset en inglés el país apareciera como "Spain", bastaría
--   añadir OR LOWER(production_countries) LIKE '%spain%').
-- ============================================================================

SELECT
    title,
    production_countries,
    original_language,
    homepage,
    vote_average
FROM movies
WHERE LOWER(production_countries) LIKE '%españa%'
   OR LOWER(production_companies) LIKE '%españa%';
