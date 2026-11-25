-- ============================================================================
-- PRÁCTICA 3 - EJERCICIO 5
-- Título: Gestión de nulos con COALESCE para obtener "NombreFinal"
-- ============================================================================
--
-- QUÉ SOLICITA EL ENUNCIADO:
-- Repositorio: movies.
-- Mostrar:
--   - país de producción (production_countries)
--   - idioma original (original_language)
--   - título (title)
--   - una columna llamada "NombreFinal" que muestre:
--       1. El título original (original_title) si está disponible (no es NULL).
--       2. Si no está disponible, el título traducido (title).
--       3. Si ninguno de los dos está informado, el texto 'Sin título'.
-- Además, ordenar los resultados ascendentemente por el país de producción.
--
-- CONCEPTO TEÓRICO UTILIZADO:
-- - Función COALESCE(valor1, valor2, valor3, ...): vista en la diapositiva
--   "Sintaxis Revisión varios nulos". Evalúa los argumentos de izquierda a
--   derecha y devuelve el primero que NO sea NULL.
-- - Alias de columna (AS NombreFinal) y ORDER BY ... ASC.
--
-- EXPLICACIÓN DE LA CONSULTA:
-- - COALESCE(original_title, title, 'Sin título') AS NombreFinal:
--     * Si original_title tiene texto, devuelve original_title.
--     * Si original_title es NULL, pasa al siguiente y devuelve title.
--     * Si ambos son NULL, pasa al tercero y devuelve la constante 'Sin título'.
-- - ORDER BY production_countries ASC: ordena alfabéticamente por país.
--
-- POR QUÉ SE UTILIZA ESTA ESTRUCTURA:
-- - IFNULL solo acepta 2 argumentos, mientras que aquí hay 3 niveles de
--   respaldo (original_title -> title -> 'Sin título'). COALESCE está pensado
--   exactamente para este caso y funciona igual en SQLite y en MySQL.
-- ============================================================================

SELECT
    production_countries,
    original_language,
    title,
    COALESCE(original_title, title, 'Sin título') AS NombreFinal
FROM movies
ORDER BY production_countries ASC;
