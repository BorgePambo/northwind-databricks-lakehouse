CREATE OR REFRESH STREAMING LIVE TABLE bronze.products
COMMENT "Dados de produtos - Camada Bronze"
AS
SELECT
  ProductID,
  ProductName,
  SupplierID,
  CategoryID,
  QuantityPerUnit,
  UnitPrice,
  UnitsInStock,
  UnitsOnOrder,
  ReorderLevel,
  Discontinued
FROM STREAM read_files(
  "/Volumes/northwind/default/raw/northwind/products/",
  format => "csv",
  header => true,
  delimiter => ";"
)
