CREATE OR REFRESH STREAMING LIVE TABLE silver.dim_customers
(
    CONSTRAINT valid_customerid EXPECT(CustomerID IS NOT NULL) ON VIOLATION DROP ROW,
    CONSTRAINT valid_phone EXPECT(Phone IS NOT NULL)
)
COMMENT "Clientes limpos - Camada Silver"
AS
SELECT
  CustomerID,
  TRIM(CompanyName) AS CompanyName,
  TRIM(ContactName) AS ContactName,
  TRIM(ContactTitle) AS ContactTitle,
  TRIM(Address) AS Address,
  TRIM(City) AS City,
  TRIM(Region) AS Region,
  TRIM(PostalCode) AS PostalCode,
  TRIM(Country) AS Country,
  TRIM(Phone) AS Phone
FROM STREAM(bronze.customers)
