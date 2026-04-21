--Returns discount rate based on membership level

CREATE FUNCTION dbo.GetDiscountRate
(
    @MembershipLevel VARCHAR(20)
)
RETURNS DECIMAL(5,2)
AS
BEGIN
    DECLARE @Rate DECIMAL(5,2);

    SET @Rate = CASE @MembershipLevel
        WHEN 'Platinum' THEN 0.40
        WHEN 'Gold'     THEN 0.30
        WHEN 'Silver'   THEN 0.20
        WHEN 'Bronze'   THEN 0.10
        ELSE 0.00
    END;

    RETURN @Rate;
END;

-- Returns all orders for a given customer

CREATE FUNCTION dbo.GetCustomerOrders
(
    @CustomerID INT
)
RETURNS TABLE
AS
RETURN
(
    SELECT
        O.OrderID,
        O.OrderDate,
        O.Orderstatus,
        O.TotalAmount,
        COUNT(OD.OrderDetailID) AS TotalItems
    FROM [Order] O
    JOIN OrderDetail OD ON O.OrderID = OD.OrderID
    WHERE O.CustomerID = @CustomerID
    GROUP BY O.OrderID, O.OrderDate, O.Orderstatus, O.TotalAmount
    HAVING COUNT(OD.OrderDetailID) >= 1
);