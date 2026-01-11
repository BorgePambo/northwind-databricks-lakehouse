CREATE MATERIALIZED VIEW gold.fact_sales AS
SELECT 
    O.OrderID,
    OD.ProductID,
    P.CategoryID,
    P.SupplierID,

    O.CustomerID,
    O.EmployeeID,
    O.ShipVia AS ShipperID,

    O.OrderDate,
    O.RequiredDate,
    O.ShippedDate,

    OD.UnitPrice,
    OD.Quantity,
    OD.Discount,

    -- métricas Gold
    OD.UnitPrice * OD.Quantity                     AS GrossAmount,
    OD.UnitPrice * OD.Quantity * (1 - OD.Discount) AS NetAmount,

    O.Freight,
    O.ShipName,
    O.ShipAddress,
    O.ShipCity,
    O.ShipRegion,
    O.ShipPostalCode

FROM northwind.silver.fact_orders AS O
INNER JOIN northwind.silver.fact_orderdetails AS OD
    ON O.OrderID = OD.OrderID
INNER JOIN northwind.silver.dim_products AS P
    ON P.ProductID = OD.ProductID;
