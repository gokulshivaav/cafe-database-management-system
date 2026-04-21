INSERT INTO [Employee] VALUES (1, 'Marcus', 'Jordan', 'Manager', '2023-01-10', 4500.00);
INSERT INTO [Employee] VALUES (2, 'Elena', 'Rodriguez', 'Head Chef', '2023-02-15', 3800.00);
INSERT INTO [Employee] VALUES (3, 'Sam', 'Wilson', 'Barista', '2023-05-20', 2500.00);
INSERT INTO [Employee] VALUES (4, 'Priya', 'Patel', 'Server', '2023-06-01', 2200.00);
INSERT INTO [Employee] VALUES (5, 'Liam', 'O''Connor', 'Server', '2023-06-15', 2200.00);s
INSERT INTO [Employee] VALUES (6, 'Chloe', 'Smith', 'Pastry Chef', '2023-08-10', 3200.00);
INSERT INTO [Employee] VALUES (7, 'David', 'Chen', 'Sous Chef', '2023-09-01', 3000.00);

INSERT INTO [Customer] VALUES (1, 'Alice', 'Wonder', '555-1234', 'alice@email.com', 120, 'Silver');
INSERT INTO [Customer] VALUES (2, 'Bob', 'Builder', '555-5678', 'bob@build.it', 450, 'Gold');
INSERT INTO [Customer] VALUES (3, 'Charlie', 'Brown', '555-9012', 'goodgrief@email.com', 50, 'Bronze');
INSERT INTO [Customer] VALUES (4, 'Diana', 'Prince', '555-3456', 'diana@themyscira.com', 800, 'Platinum');
INSERT INTO [Customer] VALUES (5, 'Ethan', 'Hunt', '555-7890', 'ethan@mission.com', 10, 'Bronze');
INSERT INTO [Customer] VALUES (6, 'Fiona', 'Gallagher', '555-2233', 'fiona@southside.com', 210, 'Silver');
INSERT INTO [Customer] VALUES (7, 'George', 'Costanza', '555-4455', 'george@vandelay.com', 5, 'Bronze');

INSERT INTO [Dish] VALUES (1, 'Classic Avocado Toast', 'Breakfast', 12.50, 'Available');
INSERT INTO [Dish] VALUES (2, 'Truffle Mac & Cheese', 'Main', 15.00, 'Available');
INSERT INTO [Dish] VALUES (3, 'Garden Caesar Salad', 'Salad', 10.00, 'Available');
INSERT INTO [Dish] VALUES (4, 'Beef Brisket Burger', 'Main', 16.50, 'Available');
INSERT INTO [Dish] VALUES (5, 'Iced Vanilla Latte', 'Beverage', 5.50, 'Available');
INSERT INTO [Dish] VALUES (6, 'New York Cheesecake', 'Dessert', 8.00, 'Available');
INSERT INTO [Dish] VALUES (7, 'Margherita Pizza', 'Main', 14.00, 'Available');

INSERT INTO [Supplier] VALUES (1, 'Fresh Farms Ltd', 'John Farmer', '555-0001', '101 Veggie Lane');
INSERT INTO [Supplier] VALUES (2, 'Gourmet Meats', 'Sarah Butcher', '555-0002', '55 Carnivore Rd');
INSERT INTO [Supplier] VALUES (3, 'Daily Dairy Co', 'Mike Milk', '555-0003', '22 Pasture Ave');
INSERT INTO [Supplier] VALUES (4, 'Ocean Catch', 'Captain Blue', '555-0004', 'Pier 9');
INSERT INTO [Supplier] VALUES (5, 'Spice World', 'Ginger Spice', '555-0005', '77 Flavor Town');
INSERT INTO [Supplier] VALUES (6, 'Bakers Best', 'Patty Cake', '555-0006', '12 Flour St');
INSERT INTO [Supplier] VALUES (7, 'Roast Masters', 'Bean Brown', '555-0007', '88 Caffeine Way');

INSERT INTO [Inventory] VALUES (1, 'Avocado', 1, 50.00, 'Units', 10.00);
INSERT INTO [Inventory] VALUES (2, 'Sourdough Bread', 6, 20.00, 'Loaves', 5.00);
INSERT INTO [Inventory] VALUES (3, 'Beef Patty', 2, 100.00, 'Units', 20.00);
INSERT INTO [Inventory] VALUES (4, 'Cheddar Cheese', 3, 15.00, 'kg', 3.00);
INSERT INTO [Inventory] VALUES (5, 'Coffee Beans', 7, 40.00, 'kg', 10.00);
INSERT INTO [Inventory] VALUES (6, 'Flour', 6, 100.00, 'kg', 25.00);
INSERT INTO [Inventory] VALUES (7, 'Mozzarella', 3, 20.00, 'kg', 5.00);

INSERT INTO [DishIngredient] VALUES (1, 1, 1, 1.00, 'Unit');
INSERT INTO [DishIngredient] VALUES (2, 1, 2, 0.10, 'Loaf');
INSERT INTO [DishIngredient] VALUES (3, 4, 3, 1.00, 'Unit');
INSERT INTO [DishIngredient] VALUES (4, 4, 4, 0.05, 'kg');
INSERT INTO [DishIngredient] VALUES (5, 5, 5, 0.02, 'kg');
INSERT INTO [DishIngredient] VALUES (6, 7, 6, 0.25, 'kg');
INSERT INTO [DishIngredient] VALUES (7, 7, 7, 0.10, 'kg');

INSERT INTO [Order] VALUES (3, 1, '2024-03-01', 'Completed', 18.00);
INSERT INTO [Order] VALUES (4, 2, '2024-03-01', 'Completed', 22.00);
INSERT INTO [Order] VALUES (4, 4, '2024-03-02', 'Completed', 16.50);
INSERT INTO [Order] VALUES (5, 6, '2024-03-02', 'Completed', 14.00);
INSERT INTO [Order] VALUES (3, 3, '2024-03-03', 'Completed', 5.50);
INSERT INTO [Order] VALUES (5, 7, '2024-03-03', 'Pending', 15.00);
INSERT INTO [Order] VALUES (4, 5, '2024-03-04', 'Completed', 30.00);

INSERT INTO [OrderDetail] VALUES (1, 1, 1, 1, 12.50);
INSERT INTO [OrderDetail] VALUES (2, 1, 5, 1, 5.50);
INSERT INTO [OrderDetail] VALUES (3, 2, 4, 1, 16.50);
INSERT INTO [OrderDetail] VALUES (4, 2, 5, 1, 5.50);
INSERT INTO [OrderDetail] VALUES (5, 3, 4, 1, 16.50);
INSERT INTO [OrderDetail] VALUES (6, 4, 7, 1, 14.00);
INSERT INTO [OrderDetail] VALUES (7, 5, 5, 1, 5.50);

INSERT INTO [Reservation] VALUES (1, 2, '2024-04-10', 4, 12);
INSERT INTO [Reservation] VALUES (2, 4, '2024-04-11', 2, 5);
INSERT INTO [Reservation] VALUES (3, 1, '2024-04-12', 1, 2);
INSERT INTO [Reservation] VALUES (4, 6, '2024-04-12', 6, 20);
INSERT INTO [Reservation] VALUES (5, 3, '2024-04-13', 3, 8);
INSERT INTO [Reservation] VALUES (6, 7, '2024-04-14', 2, 4);
INSERT INTO [Reservation] VALUES (7, 5, '2024-04-15', 5, 15);


INSERT INTO [Payment] VALUES (1, 1, '2024-03-01', 'Credit Card', 18.00, 'Success');
INSERT INTO [Payment] VALUES (2, 2, '2024-03-01', 'Cash', 22.00, 'Success');
INSERT INTO [Payment] VALUES (3, 3, '2024-03-02', 'Debit Card', 16.50, 'Success');
INSERT INTO [Payment] VALUES (4, 4, '2024-03-02', 'Mobile Pay', 14.00, 'Success');
INSERT INTO [Payment] VALUES (5, 5, '2024-03-03', 'Cash', 5.50, 'Success');
INSERT INTO [Payment] VALUES (6, 6, '2024-03-03', 'Credit Card', 15.00, 'Pending');
INSERT INTO [Payment] VALUES (7, 7, '2024-03-04', 'Debit Card', 30.00, 'Success');