-- Question 1: 
SELECT * 
FROM Products p
INNER JOIN Categories c ON p.CategoryID = c.CategoryID
ORDER BY c.CategoryName, p.ProductName;

-- Question 2:
SELECT p.ProductID, p.ProductName, p.UnitPrice, s.CompanyName
FROM Products p
INNER JOIN Suppliers s ON p.SupplierID = s.SupplierID
WHERE p.UnitPrice > 75
ORDER BY p.ProductName;

-- Question 3:
 SELECT p.ProductID, p.ProductName, p.UnitPrice, c.CategoryName, s.CompanyName
 FROM Products p
 INNER JOIN Categories c ON p.CategoryID = c.CategoryID
 INNER JOIN Suppliers s ON p.SupplierID = s.SupplierID
 ORDER BY p.ProductName;
 
 -- Question 4
 SELECT p.ProductName, c.CategoryName
 FROM Products p
 INNER JOIN Categories c ON p.CategoryID = c.CategoryID
 WHERE p.UnitPrice = (
 SELECT MAX(UnitPrice)
 FROM products
 );
 