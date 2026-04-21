CREATE TRIGGER trg_LowInventoryAlert
ON Inventory
AFTER UPDATE
AS
BEGIN
    IF EXISTS (
        SELECT 1
        FROM inserted
        WHERE QuantityInstock <= ReorderLevel
    )
    BEGIN
        PRINT 'Warning: Inventory below reorder level!';
    END;
END;

