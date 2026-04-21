-- To Get Order Details as an XML

CREATE PROCEDURE GetOrderDetailsAsXML
    @OrderID INT
AS
BEGIN
    SELECT 
        O.OrderID,
        O.OrderDate,
        O.TotalAmount,
        C.FirstName AS CustomerName,
        (
            SELECT 
                D.Dishname,
                OD.Quantity,
                OD.Price
            FROM OrderDetail OD
            JOIN Dish D ON OD.DishID = D.DishID
            WHERE OD.OrderID = O.OrderID
            FOR XML PATH('Item'), TYPE
        ) AS Items
    FROM [Order] O
    JOIN Customer C ON O.CustomerID = C.CustomerID
    WHERE O.OrderID = @OrderID
    FOR XML PATH('Order'), ROOT('Orders');
END;