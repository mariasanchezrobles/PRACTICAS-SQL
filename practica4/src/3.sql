WITH idiomas_promedio AS (
    SELECT
        original_language,
        ROUND(AVG(vote_average), 2) AS promedio_votos
    FROM movies
    GROUP BY original_language
)
SELECT
    m.title,
    m.original_language,
    m.vote_average,
    i.promedio_votos
FROM movies m
INNER JOIN idiomas_promedio i
    ON m.original_language = i.original_language
WHERE m.vote_average > i.promedio_votos
ORDER BY m.vote_average DESC;