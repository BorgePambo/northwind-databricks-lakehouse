CREATE OR REFRESH STREAMING LIVE TABLE bronze.suppliers
COMMENT "Dados de fornecedores - Camada Bronze"
AS
SELECT
  SupplierID,
  CompanyName AS CompanyName,
  ContactName,
  ContactTitle,
  Address,
  City,
  Region,
  PostalCode,
  Country,
  Phone,
  Fax,
  HomePage
FROM STREAM read_files(
  "/Volumes/northwind/default/raw/northwind/suppliers/",
  format => "csv",
  header => true,
  delimiter => ";"
)