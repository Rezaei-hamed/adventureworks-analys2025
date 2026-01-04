USE AdventureWorks2025;

-- Försäljning per år och månad
SELECT 
    YEAR(soh.OrderDate)  AS SalesYear,   --- Plockar ut året från orderdatumet och döper kolumnen till SalesYear

    MONTH(soh.OrderDate) AS SalesMonth, --- Plockar ut månaden från orderdatumet och döper kolumnen till SalesMonth

    SUM(sod.LineTotal)   AS TotalSales   --Summerar försäljningen (LineTotal) för alla orderrader i den månaden
    
FROM Sales.SalesOrderHeader soh
INNER JOIN Sales.SalesOrderDetail sod ON soh.SalesOrderID = sod.SalesOrderID  --- JOIN kopplar ihop varje order med dess rader via SalesOrderID.


GROUP BY YEAR(soh.OrderDate), MONTH(soh.OrderDate)  --Grupperar försäljningen per år och månad.
ORDER BY SalesYear, SalesMonth;
