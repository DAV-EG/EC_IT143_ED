
/*
Assignment: IT143 Week 4.2
Database: EC_IT143_DA
Author: Eguabor David
Script: 4
Purpose: Create a view showing the number
of Hello World records.
*/

USE EC_IT143_DA;
GO

CREATE OR ALTER VIEW dbo.vw_HelloWorldRecordCount
AS
SELECT
    COUNT(*) AS HelloWorldRecordCount
FROM dbo.t_hello_world;
GO

SELECT *
FROM dbo.vw_HelloWorldRecordCount;
GO
