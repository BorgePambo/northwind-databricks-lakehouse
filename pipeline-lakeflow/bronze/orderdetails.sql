CREATE OR REFRESH STREAMING LIVE TABLE bronze.orderdetails
COMMENT "Dados de detalhes de pedidos - Camada Bronze"
AS
SELECT 
  OrderID,
  ProductID,
  UnitPrice,
  Quantity,
  Discount
FROM STREAM read_files(
  "/Volumes/northwind/default/raw/northwind/orderdetails/",
  format => "csv",
  header => true,
  delimiter => ";"
)