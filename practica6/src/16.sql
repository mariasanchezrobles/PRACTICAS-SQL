WITH ciudades_por_pais AS (
    SELECT
        countrycode,
        COUNT(*) AS num_ciudades
    FROM city
    GROUP BY countrycode
),
idiomas_por_pais AS (
    SELECT
        countrycode,
        COUNT(*) AS num_idiomas
    FROM countrylanguage
    GROUP BY countrycode
)
SELECT
    c.name,
    ci.num_ciudades,
    i.num_idiomas
FROM country c
INNER JOIN ciudades_por_pais ci
    ON c.code = ci.countrycode
INNER JOIN idiomas_por_pais i
    ON c.code = i.countrycode
WHERE c.continent = 'South America'
ORDER BY ci.num_ciudades DESC;