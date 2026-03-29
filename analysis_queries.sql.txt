//Top rated movies by average rating
SELECT m.title, ROUND(AVG(r.rating),1) AS avg_rating, COUNT(r.rating_id) AS num_ratings
FROM movies m
JOIN ratings r ON m.movie_id = r.movie_id
GROUP BY m.movie_id
HAVING COUNT(r.rating_id) > 2
ORDER BY avg_rating DESC;

//Most active  users
SELECT u.name, COUNT(r.rating_id) AS total_ratings
FROM users u
JOIN ratings r ON u.user_id = r.user_id
GROUP BY u.user_id
ORDER BY total_ratings DESC;

//Movies with multiple genres
SELECT m.title, GROUP_CONCAT(g.genre_name SEPARATOR ', ') AS genres
FROM movies m
JOIN movie_genres mg ON m.movie_id = mg.movie_id
JOIN genres g ON mg.genre_id = g.genre_id
GROUP BY m.movie_id;

//Actors in most movies
SELECT a.actor_name, COUNT(ma.movie_id) AS movie_count
FROM actors a
JOIN movie_actors ma ON a.actor_id = ma.actor_id
GROUP BY a.actor_id
ORDER BY movie_count DESC;

//Top movies per genre
SELECT g.genre_name, m.title, ROUND(AVG(r.rating),1) AS avg_rating
FROM genres g
JOIN movie_genres mg ON g.genre_id = mg.genre_id
JOIN movies m ON mg.movie_id = m.movie_id
JOIN ratings r ON m.movie_id = r.movie_id
GROUP BY g.genre_id, m.movie_id
ORDER BY g.genre_name, avg_rating DESC;

//Movies a user might like
SELECT m.title, ROUND(AVG(r.rating),1) AS avg_rating
FROM movies m
JOIN ratings r ON m.movie_id = r.movie_id
WHERE m.movie_id NOT IN (
    SELECT movie_id FROM ratings WHERE user_id = 1
)
GROUP BY m.movie_id
HAVING AVG(r.rating) > 4
ORDER BY avg_rating DESC;

//Actors in Top rated movies
SELECT a.actor_name, m.title, ROUND(AVG(r.rating),1) AS avg_rating
FROM actors a
JOIN movie_actors ma ON a.actor_id = ma.actor_id
JOIN movies m ON ma.movie_id = m.movie_id
JOIN ratings r ON m.movie_id = r.movie_id
GROUP BY a.actor_id, m.movie_id
ORDER BY avg_rating DESC;

//Average Rating per Genre
SELECT g.genre_name, ROUND(AVG(r.rating),1) AS avg_rating
FROM genres g
JOIN movie_genres mg ON g.genre_id = mg.genre_id
JOIN movies m ON mg.movie_id = m.movie_id
JOIN ratings r ON m.movie_id = r.movie_id
GROUP BY g.genre_id
ORDER BY avg_rating DESC;

//Recommending for user_id=1(Alice)
SELECT 
    m.title AS Movie, 
    ROUND(AVG(r.rating),1) AS Avg_Rating,
    COUNT(r.rating_id) AS Num_Ratings
FROM movies m
JOIN ratings r ON m.movie_id = r.movie_id
WHERE m.movie_id NOT IN (
    SELECT movie_id 
    FROM ratings 
    WHERE user_id = 1
)
GROUP BY m.movie_id
HAVING COUNT(r.rating_id) > 1
ORDER BY Avg_Rating DESC, Num_Ratings DESC;