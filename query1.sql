CREATE TABLE directors (
  id INT PRIMARY KEY,
  first_name VARCHAR(25) NOT NULL,
  last_name VARCHAR(25)
);

CREATE TABLE genres (
  id INT PRIMARY KEY,
  name VARCHAR(50) NOT NULL
);

CREATE TABLE actors (
  id INT PRIMARY KEY,
  first_name VARCHAR(25) NOT NULL,
  last_name VARCHAR(25)
);

CREATE TABLE movies (
  id INT PRIMARY KEY,
  title VARCHAR(100) NOT NULL,
  release_date TIMESTAMP,
  rating FLOAT,
  director_id INT NOT NULL REFERENCES directors(id),
  genre_id INT NOT NULL REFERENCES genres(id)
);

CREATE TABLE movies_actors (
  movie_id INT NOT NULL REFERENCES movies(id),
  actor_id INT NOT NULL REFERENCES actors(id),
  role VARCHAR(30) NOT NULL
);

INSERT INTO directors (id, first_name, last_name) VALUES
(1, 'Joko', 'Anwar'),
(2, 'Mira', 'Lesmana'),
(3, 'Riri', 'Riza');

INSERT INTO genres (id, name) VALUES
(1, 'Drama'),
(2, 'Action'),
(3, 'Comedy');

INSERT INTO actors (id, first_name, last_name) VALUES
(1, 'Agus', 'Santoso'),
(2, 'Dimas', 'Pratama'),
(3, 'James', 'Wijaya'),
(4, 'Siti', 'Rahayu'),
(5, 'Budi', 'Saputra'),
(6, 'LARAS', NULL);

INSERT INTO movies (id, title, release_date, rating, director_id, genre_id) VALUES
(1, 'Langit Senja', '1999-05-10', 6, 1, 1),
(2, 'Kota Hujan', '2000-08-17', 7.5, 2, 1),
(3, 'Jejak Api', '2001-03-01', 8.2, 3, 2),
(4, 'Rumah Tua', '2004-01-15', 5, 1, 1),
(5, 'Tawa Pagi', '2005-06-20', 6, 2, 3),
(6, 'Garis Akhir', '2006-12-31', 7, 3, 2),
(7, 'Ombak Besar', '2006-07-07', 8, 1, 2),
(8, 'Teman Lama', '2010-09-09', 6, 2, 3),
(9, 'Pulang', '2007-02-02', 6.5, 3, 1),
(10, 'Malam Panjang', '2012-04-12', 7, 1, 1);

INSERT INTO movies_actors (movie_id, actor_id, role) VALUES
(1, 1, 'Arman'),
(2, 4, 'Dewi'),
(3, 2, 'Raka'),
(4, 3, 'Pak Hadi'),
(5, 5, 'Ucup'),
(6, 6, 'Nina');

INSERT INTO movies_actors (movie_id, actor_id, role) VALUES
(2, 1, 'Bayu'),
(3, 1, 'Doni'),
(4, 1, 'Rudi'),
(5, 1, 'Tono'),
(6, 1, 'Hendra'),
(1, 2, 'Fajar'),
(5, 2, 'Galih'),
(7, 2, 'Kapten Jaya'),
(8, 2, 'Andi'),
(9, 2, 'Yusuf');

SELECT * FROM movies_actors;
SELECT title, release_date FROM movies WHERE EXTRACT(YEAR FROM release_date) > 2000;
SELECT first_name, last_name FROM actors WHERE first_name ILIKE '%s';
SELECT title, rating, release_date FROM movies WHERE rating BETWEEN 5 AND 7 AND EXTRACT(YEAR FROM release_date) BETWEEN 2004 AND 2006;
SELECT title, rating FROM movies WHERE rating = 6;