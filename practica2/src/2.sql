-- ============================================================================
-- PRÁCTICA 2 - EJERCICIO 2
-- Título: Películas de la saga "Terminator" (LIKE y LOWER/UPPER)
-- ============================================================================
--
-- QUÉ SOLICITA EL ENUNCIADO:
-- Repositorio: movies.
-- Mostrar el nombre (title) y la fecha de estreno (release_date) de todas las
-- películas de la saga "Terminator". Si hubiese películas con "TERMINATOR"
-- en mayúsculas también debe mostrarlas.
--
-- CONCEPTO TEÓRICO UTILIZADO:
-- - Operador LIKE con comodines '%' (visto en "Text Operations - Sintaxis LIKE").
-- - Función de conversión a minúsculas LOWER() (o mayúsculas UPPER()) vista en
--   "Text Operations - Conversión de Texto".
--
-- EXPLICACIÓN DE LA CONSULTA:
-- - SELECT title, release_date: devuelve el título y la fecha de estreno.
-- - LOWER(title): convierte temporalmente el título a minúsculas solo para
--   hacer la comparación (no modifica los datos guardados en la tabla).
-- - LIKE '%terminator%': el símbolo '%' representa cero o más caracteres
--   cualesquiera antes o después, por lo que encuentra cualquier título que
--   contenga "terminator", "Terminator" o "TERMINATOR".
--
-- POR QUÉ SE UTILIZA ESTA ESTRUCTURA:
-- - En SQLite (y en configuraciones sensibles a mayúsculas en otros motores),
--   el operador LIKE o las comparaciones pueden distinguir mayúsculas si no se
--   normaliza el texto (nota: en SQLite LIKE es insensible solo para letras
--   ASCII, pero usar LOWER() garantiza que funcione de forma idéntica en MySQL,
--   PostgreSQL, Oracle y SQLite).
-- ============================================================================

SELECT
    title,
    release_date
FROM movies
WHERE LOWER(title) LIKE '%terminator%';
