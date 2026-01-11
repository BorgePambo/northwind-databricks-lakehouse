CREATE OR REFRESH STREAMING LIVE TABLE silver.fact_orders
(
    -- Regras de qualidade
    CONSTRAINT valid_orderid    EXPECT(OrderID IS NOT NULL) ON VIOLATION DROP ROW,
    CONSTRAINT valid_customerid EXPECT(CustomerID IS NOT NULL) ON VIOLATION DROP ROW,
    CONSTRAINT valid_employeeid EXPECT(EmployeeID IS NOT NULL) ON VIOLATION DROP ROW,
    CONSTRAINT valid_orderdate  EXPECT(OrderDate IS NOT NULL) ON VIOLATION DROP ROW
)
COMMENT "Tabela Orders - Camada Silver (limpeza, padronização e validação)"
AS
SELECT
    CAST(OrderID AS INT) AS OrderID,
    CAST(CustomerID AS STRING) AS CustomerID,
    CAST(EmployeeID AS INT) AS EmployeeID,
    CAST(OrderDate AS DATE) AS OrderDate,
    CAST(RequiredDate AS DATE) AS RequiredDate,
    CAST(ShippedDate AS DATE) AS ShippedDate,
    CAST(ShipVia AS INT) AS ShipVia,
    COALESCE(CAST(Freight AS DECIMAL(10,2)), 0) AS Freight,
    COALESCE(TRIM(ShipName), 'N/A') AS ShipName,
    COALESCE(TRIM(ShipAddress), 'N/A') AS ShipAddress,
    COALESCE(TRIM(ShipCity), 'N/A') AS ShipCity,
    COALESCE(TRIM(ShipRegion), 'N/A') AS ShipRegion,
    COALESCE(TRIM(ShipPostalCode), 'N/A') AS ShipPostalCode,
    COALESCE(TRIM(ShipCountry), 'N/A') AS ShipCountry
FROM STREAM(bronze.orders);
