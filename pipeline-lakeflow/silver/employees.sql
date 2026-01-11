CREATE OR REFRESH STREAMING LIVE TABLE silver.dim_employees
(
    CONSTRAINT valid_employeeid EXPECT(EmployeeID IS NOT NULL) ON VIOLATION DROP ROW,
    CONSTRAINT valid_lastname   EXPECT(FirstName IS NOT NULL) ON VIOLATION DROP ROW,
    CONSTRAINT valid_hiredate  EXPECT(HireDate IS NOT NULL)
)
COMMENT "Tabela Employees - Camada Silver (limpeza, padronização e validação)"
AS
SELECT
    CAST(EmployeeID AS INT) AS EmployeeID,
    TRIM(FirstName) AS FirstName,
    TRIM(LastName) AS LastName,
    TRIM(Title) AS Title,
    COALESCE(TRIM(TitleOfCourtesy), 'N/A') AS TitleOfCourtesy,
    CAST(BirthDate AS DATE) AS BirthDate,   
    CAST(HireDate AS DATE) AS HireDate,    
    COALESCE(TRIM(Address), 'N/A') AS Address,
    COALESCE(TRIM(City), 'N/A') AS City,
    COALESCE(TRIM(Region), 'N/A') AS Region,
    COALESCE(TRIM(PostalCode), 'N/A') AS PostalCode,
    COALESCE(TRIM(Country), 'N/A') AS Country,
    COALESCE(TRIM(HomePhone), 'N/A') AS HomePhone,
    COALESCE(Extension, 0) AS Extension,
    COALESCE(Notes, '') AS Notes,
    CAST(ReportsTo AS INT) AS ReportsTo,
    COALESCE(PhotoPath, '') AS PhotoPath,
    CAST(Salary AS DECIMAL(10, 2)) AS Salary
FROM STREAM(bronze.employees);
