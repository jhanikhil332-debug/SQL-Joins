use joinpractice;
create table customers
(costomerID int primary key,
customerName varchar(50),
city varchar(50));

insert into customers 
values
(1, "John Smith", "New York"),
(2, "Mary Johnson", "Chicago"),
(3, "Peter Adams", "Los Angeles"),
(4, "Nancy Miller", "Houston"),
(5, "Robert White", "Miami");



create table orders
(OrderID int primary key,
CustomerID INT ,
OrderDate date ,
Amount int );

insert into orders 
values
(101, 1, "2024-10-01", 250),
(102, 2, "2024-10-05", 300),
(103, 1, "2024-10-07", 150),
(104, 3, "2024-10-10", 450),
(105, 6, "2024-10-12", 400);

create table Payments
(PaymentID varchar(10) primary key,
CustomerID int ,
PaymentDate date ,
Amount int);

insert into Payments
values
('P001', 1, '2024-10-02', 250),
('P002', 2, '2024-10-06', 300),
('P003', 3, '2024-10-11', 450),
('P004', 4, '2024-10-15', 200);

create table Employees
(EmployeeID int ,
EmployeeName varchar(50) ,
ManagerID int);

insert into employees
values
(1, 'Alex Green', NULL),
(2, 'Brian Lee', 1),
(3, 'Carol Ray', 1),
(4, 'David Kim', 2),
(5, 'Eva Smith', 2);

use joinpractice;

##Question 1. Retrieve all customers who have placed at least one order.
SELECT DISTINCT c.*
FROM customer c
INNER JOIN Orders o
ON c.customerID = o.CustomerID

##	Question 2. Retrieve all customers and their orders, including customers who have not placed any orders.
SELECT c.CustomerName, o.OrderID, o.Amount
FROM Customers c
LEFT JOIN Orders o
ON c.CustomerID = o.CustomerID;


##Question 3. Retrieve all orders and their corresponding customers, including orders placed by unknown customers. 
SELECT c.CustomerName, o.OrderID, o.OrderDate, o.Amount
FROM Customers c
RIGHT JOIN Orders o
ON c.CustomerID = o.CustomerID;

##Question 4. Display all customers and orders, whether matched or not.
SELECT c.CustomerName, o.OrderID
FROM Customers c
LEFT JOIN Orders o
ON c.CustomerID = o.CustomerID

UNION

SELECT c.CustomerName, o.OrderID
FROM Customers c
RIGHT JOIN Orders o
ON c.CustomerID = o.CustomerID;

##Question 5. Find customers who have not placed any orders.
SELECT c.*
FROM Customers c
LEFT JOIN Orders o
ON c.CustomerID = o.CustomerID
WHERE o.OrderID IS NULL;

##Question 6. Retrieve customers who made payments but did not place any orders.
SELECT DISTINCT c.CustomerName
FROM Customers c
INNER JOIN Payments p
ON c.CustomerID = p.CustomerID
LEFT JOIN Orders o
ON c.CustomerID = o.CustomerID
WHERE o.OrderID IS NULL;

##Question 7. Generate a list of all possible combinations between Customers and Orders.
SELECT c.CustomerName, o.OrderID
FROM Customers c
CROSS JOIN Orders o;

##Question 8. Show all customers along with order and payment amounts in one table.
SELECT c.CustomerName, o.Amount AS OrderAmount, p.Amount AS PaymentAmount
FROM Customers c
LEFT JOIN Orders o
ON c.CustomerID = o.CustomerID
LEFT JOIN Payments p
ON c.CustomerID = p.CustomerID;

##Question 9. Retrieve all customers who have both placed orders and made payments.
SELECT DISTINCT c.CustomerName
FROM Customers c
INNER JOIN Orders o
ON c.CustomerID = o.CustomerID
INNER JOIN Payments p
ON c.CustomerID = p.CustomerID;




