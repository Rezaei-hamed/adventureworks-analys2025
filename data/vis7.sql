USE AdventureWorks2025;

SELECT 
    st.Name AS Region,   --- Hämtar regionens namn från SalesTerritory

    CASE    --Detta delar upp kunderna i två grupper ,individuel or store
        WHEN c.StoreID IS NULL THEN 'Individual'
        ELSE 'Store'
    END AS CustomerType,

    SUM(soh.TotalDue) / COUNT(soh.SalesOrderID) AS AvgOrderValue
    --Summerar totalbeloppet för alla ordrar i gruppen och dividerar med antal ordrar som genomsnittligt ordervärde
FROM Sales.SalesOrderHeader soh

INNER JOIN Sales.Customer c  ON soh.CustomerID = c.CustomerID    --kopplar ordern till kundtyp individuel eller store

INNER JOIN Sales.SalesTerritory st ON soh.TerritoryID = st.TerritoryID     --kopplar ordern till region.

GROUP BY     --Grupperar resultatet per region och kundtyp
    st.Name,
    CASE               --CASE‑uttrycket måste upprepas i GROUP BY eftersom det används i SELECT
        WHEN c.StoreID IS NULL THEN 'Individual'
        ELSE 'Store'
    END
ORDER BY AvgOrderValue DESC;  --Sorterar grupperna efter högst genomsnittligt ordervärde.
