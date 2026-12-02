
/*
Assignment: IT143 Week 4.2
Database: MyFC
Author: Eguabor David
Script: 3
Purpose: Count the players assigned to each team.
*/

USE MyFC;
GO

SELECT
    t.t_id,
    t.t_code,
    COUNT(p.pl_id) AS PlayerCount
FROM dbo.tblTeamDim AS t
LEFT JOIN dbo.tblPlayerDim AS p
    ON t.t_id = p.t_id
GROUP BY
    t.t_id,
    t.t_code
ORDER BY
    t.t_code;
GO
