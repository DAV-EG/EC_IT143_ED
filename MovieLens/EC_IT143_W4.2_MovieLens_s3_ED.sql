
/*
Assignment: IT143 Week 4.2
Database: MovieLens
Author: Eguabor David
Script: 3
Purpose: Count the ratings received by each movie.
*/

USE MYCommuunity;
GO

SELECT
    m.movieId,
    m.title,
    COUNT(r.rating) AS RatingCount
FROM dbo.Movies AS m
LEFT JOIN dbo.Ratings AS r
    ON m.movieId = r.movieId
GROUP BY
    m.movieId,
    m.title
ORDER BY
    RatingCount DESC;
GO
