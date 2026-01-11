CREATE OR REFRESH STREAMING LIVE TABLE silver.fact_orderdetails
(
    -- Regras de qualidade
    CONSTRAINT valid_orderid   EXPECT(OrderID IS NOT NULL) ON VIOLATION DROP ROW,
    CONSTRAINT valid_productid EXPECT(ProductID IS NOT NULL) ON VIOLATION DROP ROW,
    CONSTRAINT valid_unitprice EXPECT(UnitPrice IS NOT NULL) ON VIOLATION DROP ROW,
    CONSTRAINT valid_quantity  EXPECT(Quantity IS NOT NULL) ON VIOLATION DROP ROW
)
COMMENT "Tabela OrderDetails - Camada Silver (limpeza, padronização e validação)"
AS
SELECT
    CAST(OrderID AS INT) AS OrderID,
    CAST(ProductID AS INT) AS ProductID,
    COALESCE(CAST(UnitPrice AS DECIMAL(10,2)), 0) AS UnitPrice,
    COALESCE(CAST(Quantity AS INT), 0) AS Quantity,
    COALESCE(CAST(Discount AS DECIMAL(5,2)), 0) AS Discount
FROM STREAM(bronze.orderdetails);
