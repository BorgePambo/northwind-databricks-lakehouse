-- Please edit the sample below

CREATE OR REFRESH STREAMING LIVE TABLE silver.dim_products
(
    -- Regras de qualidade
    CONSTRAINT valid_productid EXPECT(ProductID IS NOT NULL) ON VIOLATION DROP ROW,
    CONSTRAINT valid_productname EXPECT(ProductName IS NOT NULL) ON VIOLATION DROP ROW,
    CONSTRAINT valid_supplierid EXPECT(SupplierID IS NOT NULL) ON VIOLATION DROP ROW,
    CONSTRAINT valid_categoryid EXPECT(CategoryID IS NOT NULL) ON VIOLATION DROP ROW,
    CONSTRAINT valid_price EXPECT(UnitPrice IS NOT NULL) ON VIOLATION DROP ROW
)
COMMENT "Tabela Products - Camada Silver (limpeza, padronização e validação)"
AS
SELECT
    CAST(ProductID AS INT) AS ProductID,
    TRIM(ProductName) AS ProductName,
    CAST(SupplierID AS INT) AS SupplierID,
    CAST(CategoryID AS INT) AS CategoryID,
    COALESCE(TRIM(QuantityPerUnit), 'N/A') AS QuantityPerUnit,
    COALESCE(CAST(UnitPrice AS DECIMAL(10, 2)), 0) AS UnitPrice,
    COALESCE(CAST(UnitsInStock AS INT), 0) AS UnitsInStock,
    COALESCE(CAST(UnitsOnOrder AS INT), 0) AS UnitsOnOrder,
    COALESCE(CAST(ReorderLevel AS INT), 0) AS ReorderLevel,
    COALESCE(CAST(Discontinued AS INT), 0) AS Discontinued
FROM STREAM(bronze.products);
