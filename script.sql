--Get each customer's name along with the total amount they have spent.

SELECT CustomerName,
(SELECT SUM(Amount) 
FROM Orders 
WHERE Orders.CustomerID = Customers.CustomerID) AS TotalSpent
FROM Customers;


--Get the names of customers who have placed at least one order.
SELECT CustomerName,
FROM Customers
where CustomerID in(
   SELECT Distinct CustomerID
    from Orders
);

--Find customers details who have ordered the product "Wireless Mouse".
SELECT *FROM Customers c
WHERE EXISTS (SELECT *FROM Orders o
JOIN OrderDetails od ON o.OrderID = od.OrderID
JOIN Products p ON od.ProductID = p.ProductID
WHERE o.CustomerID = c.CustomerID AND p.ProductName = 'Wireless Mouse');

--Find customers and their average order amount using a subquery in FROM.
SELECT c.CustomerName, avg_orders.AverageAmount
FROM Customers c
JOIN (SELECT CustomerID, AVG(Amount) AS AverageAmount
FROM Orders
GROUP BY CustomerID) AS avg_orders 
ON c.CustomerID = avg_orders.CustomerID;


--List the orders where the order amount is greater than the average order amount of that customer.
SELECT *
FROM Orders o
WHERE Amount > (
                 SELECT AVG(Amount)
                 FROM Orders
                 WHERE CustomerID = o.CustomerID);


--Get the name  and Price of the product  with the highest unit price.

select ProductName,UnitPrice as price
from Products
where UnitPrice=(
select max(UnitPrice) 
from Products);

--List all customers who ordered at least one product with price > 5000.
SELECT CustomerName
FROM Customers
WHERE CustomerID IN (
    SELECT o.CustomerID
    FROM Orders o
    WHERE o.OrderID IN (
        SELECT od.OrderID
        FROM OrderDetails od
        WHERE od.Price > 5000
    )
);

--Show customers who have made more than one order.
SELECT CustomerName
FROM Customers
WHERE CustomerID IN (
    SELECT CustomerID
    FROM Orders
    GROUP BY CustomerID
    HAVING COUNT(*) > 1
);


--Show customersname,ProductName and price who have made more than one order.
SELECT DISTINCT c.CustomerName,p.ProductName,p.UnitPrice
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
JOIN OrderDetails od ON o.OrderID = od.OrderID
JOIN Products p ON od.ProductID = p.ProductID
WHERE c.CustomerID IN (
    SELECT CustomerID
    FROM Orders
    GROUP BY CustomerID
    HAVING COUNT(*) > 1
);