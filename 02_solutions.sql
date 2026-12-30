-- Run 01_setup.sql first. MySQL 8.0
USE sql_assignment;
Gayatri Anil Joshi;

-- Q1: Top five orders by amount
SELECT c.CustomerName, o.OrderID, o.OrderAmount
FROM Orders o JOIN Customers c ON c.CustomerID = o.CustomerID
ORDER BY o.OrderAmount DESC, o.OrderID
LIMIT 5;

-- Q2: Names starting with A, R or S, without multiple OR conditions
SELECT CustomerID, CustomerName
FROM Customers
WHERE UPPER(LEFT(CustomerName, 1)) IN ('A','R','S');

-- Q3: Pending orders over 10000
SELECT c.CustomerName, o.OrderID, o.OrderAmount, o.Status
FROM Orders o JOIN Customers c ON c.CustomerID = o.CustomerID
WHERE o.OrderAmount > 10000 AND o.Status = 'Pending';

-- Q4: Customers registered more than 365 days ago
SELECT CustomerName, JoinDate, DATEDIFF(CURDATE(), JoinDate) AS DaysAssociated
FROM Customers
WHERE DATEDIFF(CURDATE(), JoinDate) > 365
ORDER BY DaysAssociated DESC;

-- Q5: GST and collection date
SELECT OrderID, OrderAmount AS CurrentAmount,
       ROUND(OrderAmount * 0.18, 2) AS GST,
       ROUND(OrderAmount * 1.18, 2) AS TotalAfterGST,
       DATE_ADD(OrderDate, INTERVAL 15 DAY) AS ExpectedCollectionDate
FROM Orders ORDER BY OrderID;

-- Q6: Orders ranked 11th through 20th
SELECT c.CustomerName, o.OrderID, o.OrderAmount
FROM Orders o JOIN Customers c ON c.CustomerID = o.CustomerID
ORDER BY o.OrderAmount DESC, o.OrderID
LIMIT 10 OFFSET 10;

-- Q7: Customers with no orders
SELECT c.CustomerID, c.CustomerName, c.JoinDate,
       DATEDIFF(CURDATE(), c.JoinDate) AS DaysSinceRegistration
FROM Customers c LEFT JOIN Orders o ON o.CustomerID = c.CustomerID
WHERE o.OrderID IS NULL;

-- Q8: Employee and manager names (includes the top manager)
SELECT e.EmployeeName, m.EmployeeName AS ManagerName, e.Department
FROM Employees e LEFT JOIN Employees m ON m.EmployeeID = e.ManagerID
ORDER BY e.EmployeeID;

-- Q9: First order within 30 days of joining
SELECT c.CustomerName, c.JoinDate, f.FirstOrderDate AS OrderDate,
       DATEDIFF(f.FirstOrderDate, c.JoinDate) AS DaysToFirstOrder
FROM Customers c
JOIN (SELECT CustomerID, MIN(OrderDate) AS FirstOrderDate
      FROM Orders GROUP BY CustomerID) f ON f.CustomerID = c.CustomerID
WHERE DATEDIFF(f.FirstOrderDate, c.JoinDate) BETWEEN 0 AND 30;

-- Q10: Spending category and loyalty status
SELECT c.CustomerName, COALESCE(SUM(o.OrderAmount), 0) AS TotalPurchaseAmount,
       CASE WHEN COALESCE(SUM(o.OrderAmount), 0) > 50000 THEN 'Premium'
            WHEN COALESCE(SUM(o.OrderAmount), 0) >= 20000 THEN 'Gold'
            ELSE 'Silver' END AS SpendingCategory,
       CASE WHEN c.JoinDate < '2024-01-01' THEN 'Loyal Customer'
            ELSE 'New Customer' END AS LoyaltyStatus
FROM Customers c LEFT JOIN Orders o ON o.CustomerID = c.CustomerID
GROUP BY c.CustomerID, c.CustomerName, c.JoinDate
ORDER BY TotalPurchaseAmount DESC, c.CustomerID;

-- Q11: Orders above the overall average
SELECT c.CustomerName, o.OrderID, o.OrderAmount
FROM Orders o JOIN Customers c ON c.CustomerID = o.CustomerID
WHERE o.OrderAmount > (SELECT AVG(OrderAmount) FROM Orders)
ORDER BY o.OrderAmount DESC, o.OrderID;

-- Q12: Second through sixth highest orders
SELECT c.CustomerName, o.OrderID, o.OrderAmount
FROM Orders o JOIN Customers c ON c.CustomerID = o.CustomerID
ORDER BY o.OrderAmount DESC, o.OrderID
LIMIT 5 OFFSET 1;
