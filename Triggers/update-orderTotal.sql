CREATE TRIGGER trg_UpdateOrderTotal
ON OrderDetail
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    UPDATE O
    SET TotalAmount = ISNULL((
        SELECT SUM(Quantity * Price)
        FROM OrderDetail OD
        WHERE OD.OrderID = O.OrderID
    ),0)
    FROM [Order] O
    WHERE O.OrderID IN (
        SELECT OrderID FROM inserted
        UNION
        SELECT OrderID FROM deleted
    );
END;