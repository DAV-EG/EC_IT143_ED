
/*
Assignment: IT143 Week 4.2
Database: MyFC
Author: Eguabor David
Script: 8
Purpose: Execute the player count loading procedure.
*/

USE MyFC;
GO

EXEC dbo.usp_LoadPlayerCountByTeam;
GO

SELECT *
FROM dbo.tblPlayerCountByTeam;
GO
