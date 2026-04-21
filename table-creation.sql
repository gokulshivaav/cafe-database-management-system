CREATE TABLE [Employee] (
  [EmployeeID] INT,
  [FirstName] VARCHAR(50),
  [LastName] VARCHAR(50),
  [Role] VARCHAR(50),
  [HireDate] DATE,
  [Salary] DECIMAL(10,2),
  PRIMARY KEY ([EmployeeID])
);

CREATE TABLE [Customer] (
  [CustomerID] INT,
  [FirstName] VARCHAR(50),
  [LastName] VARCHAR(50),
  [PhoneNumber] VARCHAR(15),
  [Email] VARCHAR(100),
  [LoyaltyPoints] INT,
  [MembershipLevel] VARCHAR(20),
  PRIMARY KEY ([CustomerID])
);

CREATE TABLE [Order] (
  [OrderID] INT IDENTITY(1,1),
  [EmployeeID] INT,
  [CustomerID] INT,
  [OrderDate] DATE,
  [Orderstatus] VARCHAR(20),
  [TotalAmount] DECIMAL(10,2),
  PRIMARY KEY ([OrderID]),
  CONSTRAINT [FK_Order_CustomerID]
    FOREIGN KEY ([CustomerID])
      REFERENCES [Customer]([CustomerID]),
  CONSTRAINT [FK_Order_EmployeeID]
    FOREIGN KEY ([EmployeeID])
      REFERENCES [Employee]([EmployeeID])
);

CREATE TABLE [Dish] (
  [DishID] INT,
  [Dishname] VARCHAR(100),
  [Category] VARCHAR(50),
  [Price] DECIMAL(10,2),
  [AvailabilityStatus] VARCHAR(20),
  PRIMARY KEY ([DishID])
);

CREATE TABLE [OrderDetail] (
  [OrderDetailID] INT,
  [OrderID] INT,
  [DishID] INT,
  [Quantity] INT,
  [Price] DECIMAL(10,2),
  PRIMARY KEY ([OrderDetailID]),
  CONSTRAINT [FK_OrderDetail_OrderID]
    FOREIGN KEY ([OrderID])
      REFERENCES [Order]([OrderID]),
  CONSTRAINT [FK_OrderDetail_DishID]
    FOREIGN KEY ([DishID])
      REFERENCES [Dish]([DishID])
);

CREATE TABLE [Supplier] (
  [SupplierID] INT,
  [SupplierName] VARCHAR(100),
  [ContactPerson] VARCHAR(100),
  [PhoneNumber] VARCHAR(15),
  [Address] VARCHAR(255),
  PRIMARY KEY ([SupplierID])
);

CREATE TABLE [Inventory] (
  [InventoryID] INT,
  [IngredientName] VARCHAR(100),
  [SupplierID] INT,
  [QuantityInstock] DECIMAL(10,2),
  [Unit] VARCHAR(20),
  [ReorderLevel] DECIMAL(10,2),
  PRIMARY KEY ([InventoryID]),
  CONSTRAINT [FK_Inventory_SupplierID]
    FOREIGN KEY ([SupplierID])
      REFERENCES [Supplier]([SupplierID])
);

CREATE TABLE [DishIngredient] (
  [DishIngredientID] INT,
  [DishID] INT,
  [InventoryID] INT,
  [QuantityRequired] DECIMAL(10,2),
  [Unit] VARCHAR(20),
  PRIMARY KEY ([DishIngredientID]),
  CONSTRAINT [FK_DishIngredient_DishID]
    FOREIGN KEY ([DishID])
      REFERENCES [Dish]([DishID]),
  CONSTRAINT [FK_DishIngredient_InventoryID]
    FOREIGN KEY ([InventoryID])
      REFERENCES [Inventory]([InventoryID])
);

CREATE TABLE [Reservation] (
  [ReservationID] INT,
  [CustomerID] INT,
  [ReservationDate] DATE,
  [NumberOfGuests] INT,
  [TableNumber] INT,
  PRIMARY KEY ([ReservationID]),
  CONSTRAINT [FK_Reservation_CustomerID]
    FOREIGN KEY ([CustomerID])
      REFERENCES [Customer]([CustomerID])
);

CREATE TABLE [Payment] (
  [PaymentID] INT,
  [OrderID] INT,
  [PaymentDate] DATE,
  [PaymentMethod] VARCHAR(50),
  [PaymentAmount] DECIMAL(10,2),
  [PaymentStatus] VARCHAR(20),
  PRIMARY KEY ([PaymentID]),
  CONSTRAINT [FK_Payment_OrderID]
    FOREIGN KEY ([OrderID])
      REFERENCES [Order]([OrderID])
);