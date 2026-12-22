WITH clasificacion AS (
    SELECT
        CASE
            WHEN runtime < 90 THEN 'Corta'
            WHEN runtime <= 120 THEN 'Normal'
            ELSE 'Larga'
        END AS tipo_duracion
    FROM movies
    WHERE runtime IS NOT NULL
)
SELECT
    tipo_duracion,
    COUNT(*) AS cantidad
FROM clasificacion
GROUP BY tipo_duracion
ORDER BY cantidad DESC;