-- ============================================================================
-- PRÁCTICA 2 - EJERCICIO 9
-- Título: Películas con Tagline largo (función LENGTH)
-- ============================================================================
--
-- QUÉ SOLICITA EL ENUNCIADO:
-- Repositorio: movies.
-- Mostrar el nombre (title), la longitud del Tagline, la popularidad
-- (popularity) y el propio Tagline (tagline) de aquellas películas cuyo
-- Tagline tenga más de 100 caracteres.
--
-- CONCEPTO TEÓRICO UTILIZADO:
-- - Función de texto LENGTH(campo): vista en "Text Operations - Longitud de
--   texto", devuelve el número de caracteres de una cadena.
-- - Alias de columna con AS (visto en "DML Select Statement").
--
-- EXPLICACIÓN DE LA CONSULTA:
-- - LENGTH(tagline) AS longitud_tagline: calcula cuántos caracteres tiene el
--   tagline y le pone un nombre claro a la columna resultante.
-- - WHERE LENGTH(tagline) > 100: filtra únicamente las películas cuyo tagline
--   supera los 100 caracteres.
--
-- POR QUÉ SE UTILIZA ESTA ESTRUCTURA:
-- - LENGTH() puede utilizarse tanto en el SELECT (para mostrar la longitud)
--   como en el WHERE (para filtrar por esa longitud). Funciona igual en SQLite
--   y en MySQL.
-- ============================================================================

SELECT
    title,
    LENGTH(tagline) AS longitud_tagline,
    popularity,
    tagline
FROM movies
WHERE LENGTH(tagline) > 100;
