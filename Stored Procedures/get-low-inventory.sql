-- To Get Low Inventory Details

CREATE PROCEDURE GetLowInventory
AS
BEGIN
    SELECT *
    FROM Inventory
    WHERE QuantityInstock <= ReorderLevel;
END;