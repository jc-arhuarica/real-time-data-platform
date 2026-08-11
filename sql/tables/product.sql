IF OBJECT_ID('sales.Product', 'U') IS NULL
BEGIN

CREATE TABLE sales.Product
(
    ProductID       INT IDENTITY(1,1) PRIMARY KEY,
    ProductName     VARCHAR(200) NOT NULL,
    Category        VARCHAR(100),
    Price           DECIMAL(10,2) NOT NULL,
    StockQuantity   INT NOT NULL,
    CreatedAt       DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME(),
    UpdatedAt       DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME()
);

END
GO