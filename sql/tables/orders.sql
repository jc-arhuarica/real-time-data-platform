IF OBJECT_ID('sales.Orders', 'U') IS NULL
BEGIN

CREATE TABLE sales.Orders
(
    OrderID         INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID      INT NOT NULL,
    OrderDate       DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME(),
    Status          VARCHAR(30) NOT NULL,
    TotalAmount     DECIMAL(12,2) NOT NULL,
    CreatedAt       DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME(),
    UpdatedAt       DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME(),

    CONSTRAINT FK_Orders_Customer
        FOREIGN KEY(CustomerID)
        REFERENCES sales.Customer(CustomerID)
);

END
GO