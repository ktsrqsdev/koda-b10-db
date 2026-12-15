SELECT
    m.title,
    concat_ws(' ', d.first_name, d.last_name) AS "director name",
    g.name AS "genre"
FROM movies m
JOIN directors d ON d.id = m.director_id
JOIN genres g ON g.id = m.genre_id
ORDER BY m.id
LIMIT 50;

SELECT
    concat_ws(' ', a.first_name, a.last_name) AS "actor name",
    m.title,
    ma.role
FROM actors a
JOIN movies_actors ma ON ma.actor_id = a.id
JOIN movies m ON m.id = ma.movie_id
ORDER BY a.id;