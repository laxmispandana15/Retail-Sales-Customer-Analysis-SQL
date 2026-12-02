USE retail_sales_db;


INSERT INTO Customers VALUES
(1, 'Rahul', 'Hyderabad', 'rahul@gmail.com'),
(2, 'Priya', 'Warangal', 'priya@gmail.com'),
(3, 'Ananya', 'Hyderabad', 'ananya@gmail.com'),
(4, 'Kiran', 'Vijayawada', 'kiran@gmail.com'),
(5, 'Sneha', 'Warangal', 'sneha@gmail.com'),
(6, 'Arjun', 'Chennai', 'arjun@gmail.com'),
(7, 'Meena', 'Hyderabad', 'meena@gmail.com'),
(8, 'Ravi', 'Bangalore', 'ravi@gmail.com'),
(9, 'Divya', 'Chennai', 'divya@gmail.com'),
(10, 'Akhil', 'Warangal', 'akhil@gmail.com');


INSERT INTO Products VALUES
(101, 'Laptop', 'Electronics', 55000),
(102, 'Mobile', 'Electronics', 25000),
(103, 'Headphones', 'Electronics', 2000),
(104, 'Office Chair', 'Furniture', 7000),
(105, 'Desk', 'Furniture', 12000),
(106, 'Shoes', 'Fashion', 3000),
(107, 'Watch', 'Fashion', 5000),
(108, 'Keyboard', 'Electronics', 1500);

-- Orders
INSERT INTO Orders VALUES
(1001, 1, '2026-01-05'),
(1002, 2, '2026-01-10'),
(1003, 3, '2026-01-15'),
(1004, 4, '2026-02-02'),
(1005, 5, '2026-02-08'),
(1006, 1, '2026-02-15'),
(1007, 6, '2026-03-01'),
(1008, 7, '2026-03-05'),
(1009, 8, '2026-03-12'),
(1010, 2, '2026-03-20'),
(1011, 9, '2026-04-02'),
(1012, 3, '2026-04-10'),
(1013, 4, '2026-04-15'),
(1014, 5, '2026-04-20'),
(1015, 7, '2026-04-25');

-- Order Items
INSERT INTO Order_Items VALUES
(1, 1001, 101, 1),
(2, 1001, 103, 2),
(3, 1002, 102, 1),
(4, 1002, 108, 2),
(5, 1003, 104, 1),
(6, 1003, 107, 1),
(7, 1004, 106, 2),
(8, 1005, 105, 1),
(9, 1005, 103, 1),
(10, 1006, 102, 1),
(11, 1006, 108, 1),
(12, 1007, 101, 1),
(13, 1007, 103, 1),
(14, 1008, 104, 2),
(15, 1008, 108, 1),
(16, 1009, 106, 1),
(17, 1009, 107, 2),
(18, 1010, 102, 2),
(19, 1010, 103, 2),
(20, 1011, 105, 1),
(21, 1012, 101, 1),
(22, 1012, 108, 2),
(23, 1013, 104, 1),
(24, 1014, 106, 2),
(25, 1015, 107, 1);





SHOW TABLES;

SELECT * FROM Customers;
SELECT * FROM Products;
SELECT * FROM Orders;
SELECT * FROM Order_Items;
