-- To Create an Order

CREATE PROCEDURE CreateOrder
    @EmployeeID INT,
    @CustomerID INT,
    @OrderDate DATE
AS
BEGIN
    INSERT INTO [Order] (EmployeeID, CustomerID, OrderDate, Orderstatus, TotalAmount)
    VALUES (@EmployeeID, @CustomerID, @OrderDate, 'Pending', 0);

    SELECT SCOPE_IDENTITY() AS NewOrderID;
END;
