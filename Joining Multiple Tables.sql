-- JOINS - Multiple tables
/* Using SalesDB, retrieve a list of all orders along with the related customer, product and employee details.
For each order display the following :
- Order ID
- Customer Name
- Product Name
- Sales amount
- Product price
- Salespersons Name
*/

USE SalesDB; -- used to connect to sales DB

/* Now we need all orders so orders table is the master table */

SELECT 
	o.OrderID,
	o.Sales,
	c.FirstName AS CustomerFirstName,
	c.LastName AS CustomerLastName,
	p.Product AS ProductName,
	p.Price,
	e.FirstName AS SalesPersonFirstName,
	e.LastName AS SalesPersonLastName
FROM Sales.Orders AS o
LEFT JOIN Sales.Customers as c
ON o.CustomerID = c.CustomerID
LEFT JOIN Sales.Products as p
ON o.ProductID = p.ProductID
LEFT JOIN Sales.Employees as e
ON o.SalesPersonID = e.EmployeeID


SELECT * FROM sales.Orders
SELECT * FROM Sales.Customers
Select * FROM Sales.Employees
SELECT * FROM sales.Products