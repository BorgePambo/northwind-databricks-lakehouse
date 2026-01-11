CREATE OR REFRESH STREAMING LIVE TABLE bronze.customers
COMMENT "Dados de clientes - Camada Bronze"
AS
SELECT
  CustomerID,
  CompanyName,
  ContactName,
  ContactTitle,
  Address,
  City,
  Region,
  PostalCode,
  Country,
  Phone
FROM STREAM read_files(
  "/Volumes/northwind/default/raw/northwind/customers/",
  format => "csv",
  header => true,
  delimiter => ";"
)