
/*
Assignment: IT143 Week 4.2
Database: MovieLens
Author: Eguabor David
Script: 6
Purpose: Refresh the movie rating count table.
*/

USE MYCommuunity;
GO

TRUNCATE TABLE dbo.tblMovieRatingCount;
GO

INSERT INTO dbo.tblMovieRatingCount
(
    movieId,
    title,
    RatingCount
)
SELECT
    movieId,
    title,
    RatingCount
FROM dbo.vw_MovieRatingCount;
GO

SELECT *
FROM dbo.tblMovieRatingCount
ORDER BY RatingCount DESC;
GO
