CREATE OR REFRESH STREAMING LIVE TABLE silver.dim_shippers
(
    -- Regras de qualidade
    CONSTRAINT valid_shipperid EXPECT(ShipperID IS NOT NULL) ON VIOLATION DROP ROW,
    CONSTRAINT valid_companyname EXPECT(CompanyName IS NOT NULL) 
)
COMMENT "Tabela Shippers - Camada Silver (limpeza, padronização e validação)"
AS
SELECT
    CAST(ShipperID AS INT) AS ShipperID,
    TRIM(CompanyName) AS CompanyName,
    COALESCE(TRIM(Phone), 'N/A') AS Phone
FROM STREAM(bronze.shippers);
