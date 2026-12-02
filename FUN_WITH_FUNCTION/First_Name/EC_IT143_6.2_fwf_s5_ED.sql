
USE [ EC_IT143_DA];
GO

CREATE OR ALTER FUNCTION dbo.ufn_GetFirstName
(
    @ContactName NVARCHAR(100)
)
RETURNS NVARCHAR(100)
AS
BEGIN
    /*
      This function returns the first name from
      a customer's contact name.
    */

    DECLARE @FirstName NVARCHAR(100);

    SET @FirstName =
        LEFT(
            @ContactName,
            CHARINDEX(' ', @ContactName + ' ') - 1
        );

    RETURN @FirstName;
END;
GO

-- Test the function.
SELECT dbo.ufn_GetFirstName('Maria Anders') AS FirstName;
GO
