USE AdventureWorks2025;

SELECT 
    st.Name AS Region,  --- Hämtar regionens namn från SalesTerritory och döper kolumnen till Region.


    SUM(soh.TotalDue) AS TotalSales,   --Summerar total försäljning per region
    
    COUNT(DISTINCT soh.CustomerID) AS UniqueCustomers
        --Räknar hur många unika kunder som finns i varje region
FROM Sales.SalesOrderHeader soh    --Huvudtabellen med orderhuvuden.

INNER JOIN Sales.SalesTerritory st ON soh.TerritoryID = st.TerritoryID --Kopplar varje order till rätt region.
GROUP BY st.Name    --Grupperar resultatet per region.
ORDER BY TotalSales DESC;   --Sorterar regionerna efter försäljning, högst först.
