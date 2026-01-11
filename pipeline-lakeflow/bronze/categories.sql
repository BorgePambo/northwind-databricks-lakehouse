CREATE OR REFRESH STREAMING LIVE TABLE bronze.categories
COMMENT "Dados de categorias - Camada Bronze"
AS
SELECT 
  CategoryID,
  CategoryName,
  Description
FROM STREAM read_files(
  "/Volumes/northwind/default/raw/northwind/categories/",
  format => "csv",
  header => true,
  delimiter => ";"
)