-- To Reset Customer Loyalty

CREATE PROCEDURE ResetCustomerLoyalty
AS
BEGIN
    UPDATE Customer
    SET LoyaltyPoints = 0,
        MembershipLevel = 'Bronze';
END;