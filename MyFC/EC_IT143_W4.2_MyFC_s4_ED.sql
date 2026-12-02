
/*
Assignment: IT143 Week 4.2
Database: MyFC
Author: Eguabor David
Script: 4
Purpose: Create a view showing player counts by team.
*/

USE MyFC;
GO

CREATE OR ALTER VIEW dbo.vw_PlayerCountByTeam
AS
SELECT
    t.t_id,
    t.t_code,
    COUNT(p.pl_id) AS PlayerCount
FROM dbo.tblTeamDim AS t
LEFT JOIN dbo.tblPlayerDim AS p
    ON t.t_id = p.t_id
GROUP BY
    t.t_id,
    t.t_code;
GO

SELECT *
FROM dbo.vw_PlayerCountByTeam;
GO
