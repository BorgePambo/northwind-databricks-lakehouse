CREATE OR REFRESH STREAMING LIVE TABLE bronze.orders
COMMENT "Dados de pedidos - Camada Bronze"
AS
SELECT
  OrderID,
  CustomerID,
  EmployeeID,
  OrderDate,
  RequiredDate,
  ShippedDate,
  ShipVia,
  Freight,
  ShipName,
  ShipAddress,
  ShipCity,
  ShipRegion,
  ShipPostalCode,
  ShipCountry
FROM STREAM read_files(
  "/Volumes/northwind/default/raw/northwind/orders/",
  format => "csv",
  header => true,
  delimiter => ";"
)
