CREATE TRIGGER trg_CheckDishAvailability
ON OrderDetail
INSTEAD OF INSERT
AS
BEGIN
    IF EXISTS (
        SELECT 1
        FROM inserted i
        JOIN Dish d ON i.DishID = d.DishID
        WHERE d.AvailabilityStatus <> 'Available'
    )
    BEGIN
        RAISERROR ('Dish not available', 16, 1);
        RETURN;
    END;

    INSERT INTO OrderDetail (OrderDetailID, OrderID, DishID, Quantity, Price)
    SELECT OrderDetailID, OrderID, DishID, Quantity, Price
    FROM inserted;
END;
