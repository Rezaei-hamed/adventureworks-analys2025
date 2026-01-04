USE AdventureWorks2025;

SELECT 
    YEAR(OrderDate) AS SalesYear,   --Plockar ut året från orderdatumet och döper om kolumner Salesyear
    SUM(TotalDue) AS TotalSales,    --- Summerar totalbeloppet för alla order under året

    COUNT(SalesOrderID) AS OrderCount    --Räknar hur många ordrar som lagts under året
FROM Sales.SalesOrderHeader
GROUP BY YEAR(OrderDate)  --Grupperar resultatet per år, - Detta gör att SUM() och COUNT() beräknas per år istället för totalt

ORDER BY SalesYear;   -- Sorterar resultatet i stigande ordning efter år

