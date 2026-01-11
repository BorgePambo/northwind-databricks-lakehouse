CREATE OR REFRESH STREAMING LIVE TABLE bronze.shippers
COMMENT "Dados de transportadoras - Camada Bronze"
AS
SELECT
  ShipperID,
  CompanyName,
  Phone
FROM STREAM read_files(
  "/Volumes/northwind/default/raw/northwind/shippers/",
  format => "csv",
  header => true,
  delimiter => ";"
)
