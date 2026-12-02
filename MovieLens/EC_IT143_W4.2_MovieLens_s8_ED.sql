
/*
Assignment: IT143 Week 4.2
Database: MovieLens
Author: Eguabor David
Script: 8
Purpose: Execute the movie rating count procedure.
*/

USE MYCommuunity;
GO

EXEC dbo.usp_LoadMovieRatingCount;
GO

SELECT *
FROM dbo.tblMovieRatingCount
ORDER BY RatingCount DESC;
GO
