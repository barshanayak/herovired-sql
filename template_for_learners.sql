/* IMPORTANT INSTRUCTIONS FOR LEARNERS
1) DO NOT CHANGE THE ORDER OF COLUMNS.
2) YOUR QUERY SHOULD DISPLAY COLUMNS IN THE SAME ORDER AS MENTIONED IN ALL QUESTIONS.
3) YOU CAN FIND THE ORDER OF COLUMNS IN QUESTION TEMPLATE SECTION OF EACH QUESTION.
4) USE ALIASING AS MENTIONED IN QUESTION TEMPLATE FOR ALL COLUMNS
5) DO NOT CHANGE COLUMN NAMES*/
                   
-- Question 1 (Marks: 2)
-- Objective: Retrieve data using basic SELECT statements
-- List the names of all customers in the database.
-- Question Template: Display CustomerName Column

-- Write your SQL solution here

-- Question 2 (Marks: 2)
-- Objective: Apply filtering using the WHERE clause
-- Retrieve the names and prices of all products that cost less than $15.
-- Question Template: Display ProductName Column

-- Write your SQL solution here

-- Question 3 (Marks: 2)
-- Objective: Use SELECT to extract multiple fields
-- Display all employees first and last names.
-- Question Template: Display FirstName, LastName Columns

-- Write your SQL solution here

-- Question 4 (Marks: 2)
-- Objective: Filter data using a function on date values
-- List all orders placed in the year 1997.
-- Question Template: Display OrderID, OrderDate Columns

-- Write your SQL solution here

-- Question 5 (Marks: 2)
-- Objective: Apply numeric filters
-- List all products that have a price greater than $50.
-- Question Template: Display ProductName, Price Column

-- Write your SQL solution here

-- Question 6 (Marks: 3)
-- Objective: Perform multi-table JOIN operations
-- Show the names of customers and the names of the employees who handled their orders.
-- Question Template: Display CustomerName, FirstName, LastName Columns

-- Write your SQL solution here

-- Question 7 (Marks: 3)
-- Objective: Use GROUP BY for aggregation
-- List each country along with the number of customers from that country.
-- Question Template: Display Country, CustomerCount Columns

-- Write your SQL solution here

-- Question 8 (Marks: 3)
-- Objective: Group data by a foreign key relationship and apply aggregation
-- Find the average price of products grouped by category.
-- Question Template: Display CategoryName, AvgPrice Columns

-- Write your SQL solution here

-- Question 9 (Marks: 3)
-- Objective: Use aggregation to count records per group
-- Show the number of orders handled by each employee.
-- Question Template: Display EmployeeID, OrderCount Columns

-- Write your SQL solution here

-- Question 10 (Marks: 3)
-- Objective: Filter results using values from a joined table
-- List the names of products supplied by "Exotic Liquids".
-- Question Template: Display ProductName Column

-- Write your SQL solution here

-- Question 11 (Marks: 5)
-- Objective: Rank records using aggregation and sort
-- List the top 3 most ordered products (by quantity).
-- Question Template: Display ProductID, TotalOrdered Columns

-- Write your SQL solution here

-- Question 12 (Marks: 5)
-- Objective: Use GROUP BY and HAVING to filter on aggregates
-- Find customers who have placed orders worth more than $10,000 in total.
-- Question Template: Display CustomerName, TotalSpent Columns

-- Write your SQL solution here

-- Question 13 (Marks: 5)
-- Objective: Aggregate and filter at the order level
-- Display order IDs and total order value for orders that exceed $2,000 in value.
-- Question Template: Display OrderID, OrderValue Columns

-- Write your SQL solution here

-- Question 14 (Marks: 5)
-- Objective: Use subqueries in HAVING clause
-- Find the name(s) of the customer(s) who placed the largest single order (by value).
-- Question Template: Display CustomerName, OrderID, TotalValue Column

-- Write your SQL solution here

-- Question 15 (Marks: 5)
-- Objective: Identify records using NOT IN with subquery
-- Get a list of products that have never been ordered.
-- Question Template: Display ProductName Columns

-- Write your SQL solution here

-- Solution 1 
Select CustomerName
From customers;

-- Solution 2
Select ProductName
From products
where price < 15;

-- Solution 3
select FirstName, LastName
From employees;

-- Solution 4
select OrderID, OrderDate
from orders
where year(OrderDate) = 1997;

-- Solution 5
select ProductName, Price
from products
where Price > 50;

-- Solution 6
Select c.CustomerName, e.FirstName,e.LastName
from orders as o
JOIN customers as c
on o.CustomerID = c.CustomerID
JOIN employees as e
on e.EmployeeID= o.EmployeeID ;

-- Solution 7
Select country,count(CustomerId) as CustomerCount
From customers
Group by country;

-- Solution 8
Select c.CategoryName,Avg(p.Price) as AvgPrice
from products p
join categories c
on p.CategoryID = c.CategoryID
group by c.CategoryName;

-- Solution 9
Select EmployeeID, count(OrderID) as OrderCount
from orders
Group by EmployeeID;

-- Solution 10
select p.ProductName
from products p
join suppliers s
on p.SupplierID = s.SupplierID
where s.SupplierName = "Exotic liquid";

-- Solution 11
Select ProductID, sum(Quantity) as TotalOrdered
from orderdetails
group by ProductID
Order by TotalOrdered DESC
Limit 3;

-- Solution 12
select c.CustomerName, sum(p.Price * od.Quantity) as TotalSpent
from customers c
join orders o 
on c.CustomerID = o.CustomerID
join orderdetails od 
on o.OrderID = od.OrderID
join products p 
on p.ProductID = od.ProductID
group by od.OrderID
having sum(p.Price * od.Quantity) > 10000;

-- Solution 13
select o.orderID, sum(od.Quantity * p.price) as OrderValue
from orders o
join orderdetails od
on o.OrderID = od.OrderID
join products p
on od.productID = p.productID
group by od.OrderID
Having OrderValue > 2000;

-- Solution 14
select 
    c.CustomerName,
    o.OrderID,
    sum(od.Quantity * p.Price) as TotalValue
from Customers c
join Orders o on c.CustomerID = o.CustomerID
join OrderDetails od on o.OrderID = od.OrderID
join Products p on od.ProductID = p.ProductID
group by c.CustomerName, o.OrderID
having sum(od.Quantity * p.Price) = (
    select max(TotalValue)
    from (
        select 
            sum(od.Quantity * p.Price) as TotalValue
        from OrderDetails od
        join Products p on od.ProductID = p.ProductID
        group by od.OrderID
    ) as SubQuery
);

-- Solution 15
select ProductName
from products
where ProductID not in (
	select ProductID
    from orderdetails
);









