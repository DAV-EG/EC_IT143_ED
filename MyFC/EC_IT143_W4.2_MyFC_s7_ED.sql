
/*
Assignment: IT143 Week 4.2
Database: MyFC
Author: Eguabor David
Script: 7
Purpose: Create a procedure to refresh the player count table.
*/

USE MyFC;
GO

CREATE OR ALTER PROCEDURE dbo.usp_LoadPlayerCountByTeam
AS
BEGIN
    SET NOCOUNT ON;

    TRUNCATE TABLE dbo.tblPlayerCountByTeam;

    INSERT INTO dbo.tblPlayerCountByTeam
    (
        t_id,
        t_code,
        PlayerCount
    )
    SELECT
        t_id,
        t_code,
        PlayerCount
    FROM dbo.vw_PlayerCountByTeam;
END;
GO
