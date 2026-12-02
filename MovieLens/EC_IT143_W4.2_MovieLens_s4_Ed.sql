
/*
Assignment: IT143 Week 4.2
Database: MovieLens
Author: Eguabor David
Script: 4
Purpose: Create a view showing rating counts by movie.
*/

USE MYCommuunity;
GO

CREATE OR ALTER VIEW dbo.vw_MovieRatingCount
AS
SELECT
    m.movieId,
    m.title,
    COUNT(r.rating) AS RatingCount
FROM dbo.Movies AS m
LEFT JOIN dbo.Ratings AS r
    ON m.movieId = r.movieId
GROUP BY
    m.movieId,
    m.title;
GO

SELECT *
FROM dbo.vw_MovieRatingCount
ORDER BY RatingCount DESC;
GO
