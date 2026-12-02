
/*
Assignment: IT143 Week 4.2
Database: MyFC
Author: Eguabor David
Script: 5.2
Purpose: Add a primary key to the player count table.
*/

USE MyFC;
GO

ALTER TABLE dbo.tblPlayerCountByTeam
ADD CONSTRAINT PK_tblPlayerCountByTeam
PRIMARY KEY (t_id);
GO
