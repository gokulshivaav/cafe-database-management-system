-- To Insert Customer from XML

CREATE PROCEDURE InsertCustomerFromXML
    @CustomerXML XML
AS
BEGIN
    INSERT INTO Customer (CustomerID, FirstName, LastName, PhoneNumber, Email, LoyaltyPoints, MembershipLevel)
    SELECT
        X.value('(CustomerID)[1]', 'INT'),
        X.value('(FirstName)[1]', 'VARCHAR(50)'),
        X.value('(LastName)[1]', 'VARCHAR(50)'),
        X.value('(PhoneNumber)[1]', 'VARCHAR(15)'),
        X.value('(Email)[1]', 'VARCHAR(100)'),
        0,
        'Bronze'
    FROM @CustomerXML.nodes('/Customer') AS T(X);
END;
