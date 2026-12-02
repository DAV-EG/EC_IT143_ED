
USE [ EC_IT143_DA]
GO

CREATE OR ALTER FUNCTION dbo.ufn_GetLastName
(
    @ContactName NVARCHAR(100)
)
RETURNS NVARCHAR(100)
AS
BEGIN
    /*
      This function returns the last word from
      a customer's contact name.
    */

    DECLARE @LastName NVARCHAR(100);

    SET @LastName =
        CASE
            WHEN @ContactName IS NULL THEN NULL
            WHEN CHARINDEX(' ', @ContactName) = 0 THEN ''
            ELSE RIGHT(
                @ContactName,
                CHARINDEX(' ', REVERSE(@ContactName) + ' ') - 1
            )
        END;

    RETURN @LastName;
END;
GO

-- Test the function.
SELECT dbo.ufn_GetLastName('Maria Anders') AS LastName;
GO