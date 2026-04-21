

CREATE PROCEDURE ApplyDiscountToOrder
    @OrderID INT
AS
BEGIN
    DECLARE @Total DECIMAL(10,2);
    DECLARE @Level VARCHAR(20);

    SELECT @Total = SUM(Quantity * Price)
    FROM OrderDetail
    WHERE OrderID = @OrderID;

    SELECT @Level = C.MembershipLevel
    FROM [Order] O
    JOIN Customer C ON O.CustomerID = C.CustomerID
    WHERE O.OrderID = @OrderID;

    UPDATE [Order]
    SET TotalAmount =
        CASE @Level
            WHEN 'Bronze' THEN @Total * 0.90
            WHEN 'Silver' THEN @Total * 0.80
            WHEN 'Gold' THEN @Total * 0.70
            WHEN 'Platinum' THEN @Total * 0.60
            ELSE @Total
        END
    WHERE OrderID = @OrderID;
END;