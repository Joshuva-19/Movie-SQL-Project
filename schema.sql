CREATE TABLE movies (
	movie_id INT PRIMARY KEY,
    title VARCHAR(200),
    release_year int
);
CREATE TABLE users(
	user_id INT PRIMARY KEY,
    name VARCHAR(100),
    country VARCHAR(100)
);
CREATE TABLE ratings(
	rating_id INT PRIMARY KEY,
    user_id INT,
    movie_id INT,
    rating DECIMAL(2,1),
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (movie_id) REFERENCES movies(movie_id)
);
CREATE TABLE actors(
	actor_id INT PRIMARY KEY,
    actor_name VARCHAR(100)
);
CREATE TABLE movie_actors(
	movie_id INT,
    actor_id INT,
    FOREIGN KEY (movie_id) REFERENCES movies(movie_id),
    FOREIGN KEY (actor_id) REFERENCES actors(actor_id)
);
CREATE TABLE genres(
	genre_id INT PRIMARY KEY,
    genre_name VARCHAR(100)
);
CREATE TABLE movie_genres(
	movie_id INT,
    genre_id INT,
    FOREIGN KEY (movie_id) REFERENCES movies(movie_id),
    FOREIGN KEY (genre_id) REFERENCES genres(genre_id)
);