CREATE OR REFRESH STREAMING LIVE TABLE bronze.employees
COMMENT "Dados de funcionários - Camada Bronze"
AS
SELECT
  EmployeeID,
  LastName,
  FirstName,
  Title,
  TitleOfCourtesy,
  BirthDate,
  HireDate,
  Address,
  City,
  Region,
  PostalCode,
  Country,
  HomePhone,
  Extension,
  Notes,
  ReportsTo,
  PhotoPath,
  Salary
FROM STREAM read_files(
  "/Volumes/northwind/default/raw/northwind/employees/",
  format => "csv",
  header => true,
  delimiter => ";"
)