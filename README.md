# Café Management Database — MS SQL Server


---

## Project Overview

This project implements a fully normalised MS SQL Server database for a café management system. It includes 10 tables with referential integrity constraints, stored procedures, XML operations, user defined functions, triggers, and views.

---

## Folder Structure

```
cafe-management/
│
├── README.md                        ← You are here
│
├── 1_table-creation.sql             ← Create all 10 tables
├── 2_data-insertion.sql             ← Insert 7 sample records per table
├── 3_xml-column.sql                 ← Add XML column to Order table
│
├── stored-procedures/
│   ├── create-order.sql             ← Create a new order
│   ├── get-low-inventory.sql        ← Get items below reorder level
│   ├── order-discount.sql           ← Apply membership discount to order
│   ├── order-deletion.sql           ← Delete orders by customer and status
│   ├── reset-customer-loyalty.sql   ← Reset all loyalty points
│   ├── xml-insert-customer.sql      ← Insert customer from XML input
│   └── xml-get-order-details.sql    ← Get order details as XML output
│
├── functions/
│   └── user-defined-functions.sql   ← Scalar UDF + Table-Valued UDF
│
├── triggers/
│   ├── check-dishavailability.sql   ← Prevent unavailable dish orders
│   ├── update-orderTotal.sql        ← Auto-recalculate order total
│   ├── update-loyaltyPoints.sql     ← Auto-update loyalty points and tier
│   └── Low-InventoryAlert.sql       ← Alert when stock below reorder level
│
├── views/
│   ├── view_topDishes.sql           ← Revenue and sales per dish
│   └── view_employeeOrders.sql      ← Orders handled per employee
│
└── queries/
    └── xml-queries.sql              ← XQuery operations (.value .modify .exist)
```
---
## Entity Relationship Diagram

![ER Diagram](https://github.com/user-attachments/assets/ba7b31a8-4dc3-4f3b-868b-8d236b431783)

---

---
## Execution Order

> **IMPORTANT:** Always run the files in the exact order below.
> Running them out of order will cause errors due to table dependencies.

---

### Step 1 — Create Tables
```
Run: 1_table-creation.sql
```
Creates all 10 normalised tables with Primary Keys and Foreign Key constraints:
Employee, Customer, Order, Dish, OrderDetail, Supplier, Inventory, DishIngredient, Reservation, Payment.

---

### Step 2 — Insert Sample Data
```
Run: 2_data-insertion.sql
```
Inserts 7 sample records into every table. Must be run after Step 1.

---

### Step 3 — Add XML Column
```
Run: 3_xml-column.sql
```
Adds an XML data type column called `OrderNotes` to the Order table and populates it with structured XML data for all 7 orders.

---

### Step 4 — Create Stored Procedures
Run each file in the `stored-procedures/` folder in any order:

| File | Purpose |
|------|---------|
| create-order.sql | Creates a new pending order |
| get-low-inventory.sql | Returns items at or below reorder level |
| order-discount.sql | Applies membership-based discount to an order |
| order-deletion.sql | Deletes orders using DELETE and AND in WHERE |
| reset-customer-loyalty.sql | Resets all loyalty points to zero |
| xml-insert-customer.sql | Inserts a new customer from XML input parameter |
| xml-get-order-details.sql | Returns full order details formatted as XML |

---

### Step 5 — Create Triggers
Run each file in the `triggers/` folder in any order:

| File | Trigger Type | Business Rule |
|------|-------------|---------------|
| check-dishavailability.sql | INSTEAD OF INSERT | Blocks orders for unavailable dishes |
| update-orderTotal.sql | AFTER INSERT/UPDATE/DELETE | Recalculates order total automatically |
| update-loyaltyPoints.sql | AFTER INSERT/UPDATE | Updates loyalty points and membership tier |
| Low-InventoryAlert.sql | AFTER UPDATE | Prints warning when stock falls below reorder level |

---

### Step 6 — Create User Defined Functions
```
Run: functions/user-defined-functions.sql
```

| Function | Type | Purpose |
|----------|------|---------|
| dbo.GetDiscountRate | Scalar UDF | Returns discount rate for a given membership level |
| dbo.GetCustomerOrders | Table-Valued UDF | Returns all orders for a given customer with item counts |

---

### Step 7 — Create Views
Run each file in the `views/` folder in any order:

| File | View Name | Purpose | Used By |
|------|-----------|---------|---------|
| view_topDishes.sql | view_TopDishes | Revenue and quantity sold per dish | Chef and owner |
| view_employeeOrders.sql | view_EmployeeOrders | Orders handled and value per employee | HR and manager |

---

### Step 8 — Run XML Queries
```
Run: queries/xml-queries.sql
```
Demonstrates three XQuery operations on the XML data type column:

| Operation | Method | What it does |
|-----------|--------|-------------|
| Retrieve | .value() | Extracts XML content as relational columns |
| Modify | .modify() | Inserts a new element into existing XML |
| Search | .exist() | Filters rows based on XML content |

---

## How to Test Stored Procedures

After running all steps above, test each procedure using these sample calls:

```sql
-- Create a new order
EXEC CreateOrder @EmployeeID = 1, @CustomerID = 2, @OrderDate = '2024-05-01';

-- Get low inventory items
EXEC GetLowInventory;

-- Apply discount to an order
EXEC ApplyDiscountToOrder @OrderID = 1;

-- Delete orders by customer and status
EXEC DeleteOldOrders @CustomerID = 7, @OrderStatus = 'Pending';

-- Reset all loyalty points
EXEC ResetCustomerLoyalty;

-- Get order details as XML
EXEC GetOrderDetailsAsXML @OrderID = 1;

-- Insert customer from XML
EXEC InsertCustomerFromXML @CustomerXML = '
<Customer>
  <CustomerID>8</CustomerID>
  <FirstName>Test</FirstName>
  <LastName>User</LastName>
  <PhoneNumber>555-9999</PhoneNumber>
  <Email>test@email.com</Email>
</Customer>';
```

---

## How to Test User Defined Functions

```sql
-- Test scalar UDF
SELECT dbo.GetDiscountRate('Gold')     AS GoldRate,
       dbo.GetDiscountRate('Platinum') AS PlatinumRate,
       dbo.GetDiscountRate('Silver')   AS SilverRate,
       dbo.GetDiscountRate('Bronze')   AS BronzeRate;

-- Test table-valued UDF
SELECT * FROM dbo.GetCustomerOrders(3);

-- Combined query using both UDFs
SELECT
    C.FirstName + ' ' + C.LastName        AS CustomerName,
    C.MembershipLevel,
    dbo.GetDiscountRate(C.MembershipLevel) AS DiscountRate,
    F.OrderID,
    F.OrderDate,
    F.TotalAmount,
    F.TotalItems
FROM Customer C
CROSS APPLY dbo.GetCustomerOrders(C.CustomerID) F
ORDER BY C.LastName ASC, F.OrderDate ASC;
```

---

## How to Query the Views

```sql
-- Top dishes by revenue
SELECT TOP 3
    Dishname,
    Category,
    TotalQuantitySold,
    TotalRevenue
FROM view_TopDishes
WHERE TotalQuantitySold >= 1
AND TotalRevenue > 0
ORDER BY TotalRevenue DESC;

-- Employee performance
SELECT
    EmployeeName,
    Role,
    TotalOrdersHandled,
    TotalValueHandled,
    AverageOrderValue
FROM view_EmployeeOrders
WHERE TotalOrdersHandled >= 1
AND TotalValueHandled > 0
ORDER BY TotalValueHandled DESC;
```

---

## Database Schema Summary

| Table | Primary Key | Foreign Keys |
|-------|------------|-------------|
| Employee | EmployeeID | — |
| Customer | CustomerID | — |
| Order | OrderID (IDENTITY) | EmployeeID, CustomerID |
| Dish | DishID | — |
| OrderDetail | OrderDetailID | OrderID, DishID |
| Supplier | SupplierID | — |
| Inventory | InventoryID | SupplierID |
| DishIngredient | DishIngredientID | DishID, InventoryID |
| Reservation | ReservationID | CustomerID |
| Payment | PaymentID | OrderID |

---


