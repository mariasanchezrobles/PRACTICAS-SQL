-- ============================================================================
-- PRÁCTICA 3 - EJERCICIO 3
-- Título: Películas japonesas estrenadas en horario nocturno (22:00 - 05:00)
-- ============================================================================
--
-- QUÉ SOLICITA EL ENUNCIADO:
-- Repositorio: movies.
-- Mostrar:
--   - id (movie_id)
--   - título (title)
--   - popularidad (popularity)
--   - promedio de votación (vote_average)
--   - fecha y hora de estreno (release_date y hora extraída)
--   - país de producción (production_countries)
-- De todas las películas cuyo país de producción contenga "Japan" y cuya hora
-- de estreno esté comprendida entre las 22:00 y las 05:00.
--
-- CONCEPTO TEÓRICO UTILIZADO:
-- - Sintaxis AND / OR con paréntesis (diapositiva "Sintaxis AND / OR"):
--   cuando se mezclan AND y OR en un mismo WHERE, es obligatorio agrupar
--   el OR entre paréntesis para respetar la prioridad lógica.
-- - Funciones de fecha/hora: extracción de hora desde un campo DATETIME.
--
-- EXPLICACIÓN DE LA CONSULTA:
-- - strftime('%H:%M', release_date) AS hora_estreno: función nativa de SQLite
--   que extrae la hora y minutos en formato 'HH:MM' (de '00:00' a '23:59').
-- - WHERE LOWER(production_countries) LIKE '%japan%': filtra Japón.
-- - AND (strftime('%H:%M', release_date) >= '22:00'
--        OR strftime('%H:%M', release_date) <= '05:00'):
--   El tramo nocturno cruza la medianoche (22, 23, 00, 01, 02, 03, 04, 05).
--   ¡MUY IMPORTANTE PARA EXAMEN! No se puede usar BETWEEN '22:00' AND '05:00'
--   porque 22:00 es mayor que 05:00 y BETWEEN exigiría (>= 22:00 AND <= 05:00),
--   que es imposible. Por eso se usa OR dentro de paréntesis.
--
-- EQUIVALENTE EN MYSQL (apuntes de clase):
-- - En MySQL (donde se usa HOUR() o TIME() / DATE_FORMAT()), sería:
--     WHERE LOWER(production_countries) LIKE '%japan%'
--       AND (HOUR(release_date) >= 22 OR HOUR(release_date) <= 5);
--   (o comparando TIME(release_date) >= '22:00:00' OR TIME(release_date) <= '05:00:00').
-- - En esta versión usamos strftime() para que funcione en tu SQLite de VS Code.
-- ============================================================================

SELECT
    movie_id,
    title,
    popularity,
    vote_average,
    release_date,
    strftime('%H:%M', release_date) AS hora_estreno,
    production_countries
FROM movies
WHERE LOWER(production_countries) LIKE '%japan%'
  AND (
      strftime('%H:%M', release_date) >= '22:00'
      OR strftime('%H:%M', release_date) <= '05:00'
  );
