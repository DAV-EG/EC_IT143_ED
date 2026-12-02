
/*
Assignment: IT143 Week 4.2
Database: MovieLens
Author: Eguabor David
Script: 7
Purpose: Create a procedure to refresh the movie rating count table.
*/

USE MYCommuunity;
GO

CREATE OR ALTER PROCEDURE dbo.usp_LoadMovieRatingCount
AS
BEGIN
    SET NOCOUNT ON;

    TRUNCATE TABLE dbo.tblMovieRatingCount;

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
END;
GO
