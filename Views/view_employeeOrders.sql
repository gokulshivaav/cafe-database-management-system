CREATE VIEW view_EmployeeOrders AS
SELECT
    E.EmployeeID,
    E.FirstName + ' ' + E.LastName  AS EmployeeName,
    E.Role,
    COUNT(O.OrderID)                AS TotalOrdersHandled,
    SUM(O.TotalAmount)              AS TotalValueHandled,
    AVG(O.TotalAmount)              AS AverageOrderValue
FROM Employee E
JOIN [Order] O ON E.EmployeeID = O.EmployeeID
GROUP BY E.EmployeeID, E.FirstName, E.LastName, E.Role;