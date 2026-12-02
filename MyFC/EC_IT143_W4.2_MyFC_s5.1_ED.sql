
/*
Assignment: IT143 Week 4.2
Database: MyFC
Author: Eguabor David
Script: 5.1
Purpose: Create a table from the player count view.
*/

USE MyFC;
GO

SELECT *
INTO dbo.tblPlayerCountByTeam
FROM dbo.vw_PlayerCountByTeam;
GO

SELECT *
FROM dbo.tblPlayerCountByTeam;
GO
