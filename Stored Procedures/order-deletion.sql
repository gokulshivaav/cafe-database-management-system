CREATE PROCEDURE DeleteOldOrders
    @CustomerID INT,
    @OrderStatus VARCHAR(20)
AS
BEGIN
    DELETE FROM [Order]
    WHERE CustomerID = @CustomerID
    AND Orderstatus = @OrderStatus;

    SELECT COUNT(*) AS RemainingOrders
    FROM [Order]
    WHERE CustomerID = @CustomerID;
END;