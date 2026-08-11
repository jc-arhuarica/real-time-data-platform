IF OBJECT_ID('sales.OrderItem', 'U') IS NULL
BEGIN

CREATE TABLE sales.OrderItem
(
    OrderItemID     INT IDENTITY(1,1) PRIMARY KEY,
    OrderID         INT NOT NULL,
    ProductID       INT NOT NULL,
    Quantity        INT NOT NULL,
    UnitPrice       DECIMAL(10,2) NOT NULL,
    CreatedAt       DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME(),

    CONSTRAINT FK_OrderItem_Order
        FOREIGN KEY(OrderID)
        REFERENCES sales.Orders(OrderID),

    CONSTRAINT FK_OrderItem_Product
        FOREIGN KEY(ProductID)
        REFERENCES sales.Product(ProductID)
);

END
GO