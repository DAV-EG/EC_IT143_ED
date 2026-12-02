
/*
Assignment: IT143 Week 4.2
Database: EC_IT143_DA
Author: Eguabor David
Script: 7
Purpose: Create a procedure to refresh
the Hello World count table.
*/

USE EC_IT143_DA;
GO

CREATE OR ALTER PROCEDURE dbo.usp_LoadHelloWorldRecordCount
AS
BEGIN
    SET NOCOUNT ON;

    TRUNCATE TABLE dbo.tblHelloWorldRecordCount;

    INSERT INTO dbo.tblHelloWorldRecordCount
    (
        HelloWorldRecordCount
    )
    SELECT
        HelloWorldRecordCount
    FROM dbo.vw_HelloWorldRecordCount;
END;
GO
