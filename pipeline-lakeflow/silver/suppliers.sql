CREATE OR REFRESH STREAMING LIVE TABLE silver.dim_suppliers
(
    -- Regras de integridade / qualidade
    CONSTRAINT valid_supplierid   EXPECT(SupplierID IS NOT NULL) ON VIOLATION DROP ROW,
    CONSTRAINT valid_companyname  EXPECT(CompanyName IS NOT NULL) ON VIOLATION DROP ROW
)
COMMENT "Tabela Suppliers - Camada Silver (limpeza, padronização e validação)"
AS
SELECT
    CAST(SupplierID AS INT) AS SupplierID,
    TRIM(CompanyName) AS CompanyName,
    COALESCE(TRIM(ContactName), 'N/A') AS ContactName,
    COALESCE(TRIM(ContactTitle), 'N/A') AS ContactTitle,
    COALESCE(TRIM(Address), 'N/A') AS Address,
    COALESCE(TRIM(City), 'N/A') AS City,
    COALESCE(TRIM(Region), 'N/A') AS Region,
    COALESCE(TRIM(PostalCode), 'N/A') AS PostalCode,
    COALESCE(TRIM(Country), 'N/A') AS Country,
    COALESCE(TRIM(Phone), 'N/A') AS Phone,
    COALESCE(TRIM(Fax), 'N/A') AS Fax,
    COALESCE(TRIM(HomePage), 'N/A') AS HomePage
FROM STREAM(bronze.suppliers);
