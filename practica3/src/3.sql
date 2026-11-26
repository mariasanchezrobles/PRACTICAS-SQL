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
