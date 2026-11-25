-- ============================================================================
-- PRÁCTICA 2 - EJERCICIO 4
-- Título: Películas que no han sido estrenadas (operador de desigualdad)
-- ============================================================================
--
-- QUÉ SOLICITA EL ENUNCIADO:
-- Repositorio: movies.
-- Conocer el nombre (title), el estado (movie_status) y el presupuesto (budget)
-- de las películas que no han sido estrenadas.
--
-- CONCEPTO TEÓRICO UTILIZADO:
-- - Filtrado con WHERE mediante desigualdad (!= o <>), equivalente a negar
--   la igualdad con 'Released'.
--
-- EXPLICACIÓN DE LA CONSULTA:
-- - SELECT title, movie_status, budget: muestra las tres columnas pedidas.
-- - WHERE movie_status != 'Released': selecciona todas las filas cuyo estado
--   es distinto de 'Released' (por ejemplo, 'Post Production' o 'Rumored').
--
-- POR QUÉ SE UTILIZA ESTA ESTRUCTURA:
-- - En lugar de enumerar uno a uno los estados no estrenados ('Rumored',
--   'Post Production', etc.), excluir 'Released' garantiza que aparezcan todos
--   los demás estados. (En la Práctica 3 verás que también puede escribirse
--   como: WHERE movie_status NOT IN ('Released')).
-- ============================================================================

SELECT
    title,
    movie_status,
    budget
FROM movies
WHERE movie_status != 'Released';
