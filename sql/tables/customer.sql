IF OBJECT_ID('sales.Customer', 'U') IS NULL
BEGIN

CREATE TABLE sales.Customer
(
    CustomerID      INT IDENTITY(1,1) PRIMARY KEY,
    FirstName       VARCHAR(100) NOT NULL,
    LastName        VARCHAR(100) NOT NULL,
    Email           VARCHAR(255) NOT NULL UNIQUE,
    Phone           VARCHAR(25),
    CreatedAt       DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME(),
    UpdatedAt       DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME()
);

END
GO