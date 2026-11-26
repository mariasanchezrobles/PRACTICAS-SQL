SELECT
    title,
    revenue,
    budget
FROM movies
WHERE movie_status = 'Released'
  AND revenue <= budget;
