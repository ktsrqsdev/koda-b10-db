SELECT 
    d.id,
    concat_ws(' ', d.first_name, d.last_name) AS "director name",
    COUNT(DISTINCT m.genre_id) AS "jumlah genre"
FROM directors d
LEFT JOIN movies m ON m.director_id = d.id
GROUP BY d.id
ORDER BY d.id;

-- SELECT * FROM movies_acto;

SELECT
    a.id, 
    concat_ws(' ', a.first_name, a.last_name) AS "actor name",
    COUNT(ma.role) AS "jumlah role"
FROM actors a
JOIN movies_actors ma ON ma.actor_id = a.id
GROUP BY a.id
HAVING COUNT(ma.role) > 5;

-- SELECT * FROM movies;

SELECT 
    d.id,
    concat_ws(' ', d.first_name, d.last_name) AS "director name",
    COUNT(m.id) AS "jumlah movie"
FROM directors d
JOIN movies m ON m.director_id = d.id
GROUP BY d.id
ORDER BY "jumlah movie" DESC
LIMIT 1;

SELECT 
    EXTRACT(YEAR FROM release_date) AS "tahun",
    COUNT(*) AS "jumlah movie"
FROM movies
WHERE release_date IS NOT NULL
GROUP BY tahun
ORDER BY "jumlah movie" DESC
LIMIT 1;

SELECT
    m.id,
    m.title,
    STRING_AGG(concat_ws(' ', a.first_name, a.last_name), ', ') AS actors
FROM movies m
JOIN movies_actors ma ON ma.movie_id = m.id
JOIN actors a ON a.id = ma.actor_id
GROUP BY m.id
ORDER BY m.id;