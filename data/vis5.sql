USE AdventureWorks2025;

SELECT TOP 10
    p.Name AS ProductName,
    SUM(sod.LineTotal) AS TotalSales  --Summerar försäljningen för varje produkt,är värdet av varje orderrad (antal × pris × rabatter)
FROM Production.Product p
INNER JOIN Sales.SalesOrderDetail sod ON p.ProductID = sod.ProductID  --- Kopplar varje produkt till dess försäljningsrader

GROUP BY p.Name    --- Grupperar resultatet per produktnamn

ORDER BY TotalSales DESC; --Sorterar produkterna efter total försäljning, högst först
