# 🎬 Movie Recommendation System (SQL Project)

## 📌 Overview
This project demonstrates SQL skills by building a movie recommendation system using a relational database.

## 🛠️ Technologies
- MySQL
- SQL (Joins, Subqueries, Aggregates)

## 🗂️ Database Design
- Movies
- Users
- Ratings
- Actors
- Genres
- Movie_Actors (Many-to-Many)
- Movie_Genres (Many-to-Many)

## 📊 Features
- Top-rated movies analysis
- Most active users
- Genre-based insights
- Actor analysis
- Personalized movie recommendations

## 🚀 Key Skills Demonstrated
- Joins (INNER JOIN)
- Subqueries
- GROUP BY, HAVING
- Aggregate functions (AVG, COUNT)
- Database design & normalization

## 📌 Sample Query
```sql
SELECT m.title, AVG(r.rating)
FROM movies m
JOIN ratings r ON m.movie_id = r.movie_id
GROUP BY m.movie_id;