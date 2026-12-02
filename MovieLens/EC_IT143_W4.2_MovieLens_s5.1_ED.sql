
/*
Assignment: IT143 Week 4.2
Database: MovieLens
Author: Eguabor David
Script: 5.1
Purpose: Create a table from the movie rating count view.
*/

USE MYCommuunity;
GO

SELECT *
INTO dbo.tblMovieRatingCount
FROM dbo.vw_MovieRatingCount;
GO

SELECT *
FROM dbo.tblMovieRatingCount;
GO
