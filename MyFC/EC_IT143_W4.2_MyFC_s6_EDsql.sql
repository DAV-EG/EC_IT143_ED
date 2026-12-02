
/*
Assignment: IT143 Week 4.2
Database: MyFC
Author: Eguabor David
Script: 6
Purpose: Refresh the player count table from the view.
*/

USE MyFC;
GO

TRUNCATE TABLE dbo.tblPlayerCountByTeam;
GO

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
GO

SELECT *
FROM dbo.tblPlayerCountByTeam;
GO
