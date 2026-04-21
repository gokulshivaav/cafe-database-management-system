CREATE VIEW view_TopDishes AS
SELECT
    D.DishID,
    D.Dishname,
    D.Category,
    D.Price,
    COUNT(OD.OrderDetailID)  AS TotalOrders,
    SUM(OD.Quantity)         AS TotalQuantitySold,
    SUM(OD.Quantity * OD.Price) AS TotalRevenue
FROM Dish D
JOIN OrderDetail OD ON D.DishID = OD.DishID
GROUP BY D.DishID, D.Dishname, D.Category, D.Price;