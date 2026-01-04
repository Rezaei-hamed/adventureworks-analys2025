USE AdventureWorks2025;


SELECT 
    pc.Name AS CategoryName,     --Hämtar namnet på produktkategorin
    SUM(sod.LineTotal) AS Totalförsäljning   --Summerar försäljningen för alla produkter i kategorin
FROM Production.ProductCategory pc

INNER JOIN Production.ProductSubcategory psc ON pc.ProductCategoryID = psc.ProductCategoryID
INNER JOIN Production.Product p ON psc.ProductSubcategoryID = p.ProductSubcategoryID
INNER JOIN Sales.SalesOrderDetail sod ON p.ProductID = sod.ProductID

GROUP BY pc.Name
ORDER BY Totalförsäljning DESC;     --Sorterar kategorierna efter total försäljning
