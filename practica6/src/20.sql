-- Errores encontrados en la consulta original:
-- 1. Columna no agrupada: "title" aparece en SELECT pero no en GROUP BY ni dentro de una función de agregación (y el enunciado solo pide idioma y nota media).
-- 2. Filtro de agregación y alias en WHERE: "media > 6" no puede ir en WHERE (WHERE se ejecuta antes de GROUP BY y no admite agregados ni alias del SELECT); debe ir en HAVING como AVG(vote_average) > 6.
-- 3. Comparación errónea con NULL y condición incompleta: "runtime = NULL" siempre evalúa a desconocido; debe ser "runtime IS NOT NULL AND runtime > 0".
-- 4. Condición faltante en HAVING: falta exigir al menos 20 películas por idioma (COUNT(*) >= 20).

SELECT
    original_language,
    AVG(vote_average) AS media
FROM movies
WHERE runtime IS NOT NULL
  AND runtime > 0
GROUP BY original_language
HAVING AVG(vote_average) > 6
   AND COUNT(*) >= 20
ORDER BY media DESC;