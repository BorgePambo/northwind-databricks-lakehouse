CREATE OR REFRESH STREAMING LIVE TABLE silver.dim_categories
(
    CONSTRAINT category_id  EXPECT(CategoryID IS NOT NULL) ON VIOLATION DROP ROW,
    CONSTRAINT category_name EXPECT(CategoryName IS NOT NULL)
)
COMMENT "Dados de categorias - Camada Silver"
AS
SELECT
  CAST(CategoryID AS INT) AS CategoryID,
  TRIM(CategoryName) AS CategoryName,
  TRIM(Description) AS Description
FROM STREAM(bronze.categories)
