USE AdventureWorks2025



SELECT * FROM Production.ProductCategory
SELECT * FROM Production.ProductSubcategory
SELECT * FROM Production.Product

SELECT 
    pc.Name AS CategoryName,   --Hämtar kategorins namn 
    COUNT(DISTINCT p.ProductID) AS ProductCount   --Räknar hur många produkter som tillhör varje kategori.

FROM Production.ProductCategory pc    --- Startar från kategoritabellen

INNER JOIN Production.ProductSubcategory psc ON pc.ProductCategoryID = psc.ProductSubcategoryID

INNER JOIN Production.Product p ON psc.ProductSubcategoryID = p.ProductSubcategoryID 


INNER JOIN Production.Product p ON psc.ProductSubcategoryID = p.ProductSubcategoryID
GROUP BY pc.Name  --- Grupperar resultatet per kategori

ORDER BY ProductCount DESC

