
/*
Assignment: IT143 Week 4.2
Database: MovieLens
Author: Eguabor David
Script: 5.2
Purpose: Add a primary key to the movie rating count table.
*/

USE MYCommuunity;
GO

ALTER TABLE dbo.tblMovieRatingCount
ADD CONSTRAINT PK_tblMovieRatingCount
PRIMARY KEY (movieId);
GO
