
USE [ EC_IT143_DA]
GO

CREATE OR ALTER TRIGGER dbo.trg_UpdateLastModified
ON dbo.t_w3_schools_customers
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- Prevent the trigger from running again
    -- because of its own update.
    IF TRIGGER_NESTLEVEL() > 1
        RETURN;

    -- Record the date and time of the update.
    UPDATE c
    SET LastModified = SYSDATETIME()
    FROM dbo.t_w3_schools_customers AS c
    INNER JOIN inserted AS i
        ON c.CustomerID = i.CustomerID;
END;
GO