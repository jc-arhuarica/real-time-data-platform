USE RetailDB;
GO

SET NOCOUNT ON;
GO

----------------------------------------------------------
-- Order 1
----------------------------------------------------------

DECLARE @OrderID INT;

INSERT INTO sales.Orders
(
    CustomerID,
    OrderDate,
    Status,
    TotalAmount
)
VALUES
(
    1,
    GETDATE(),
    'NEW',
    0
);

SET @OrderID = SCOPE_IDENTITY();

INSERT INTO sales.OrderItem
(
    OrderID,
    ProductID,
    Quantity,
    UnitPrice
)
SELECT
    @OrderID,
    1,
    1,
    Price
FROM sales.Product
WHERE ProductID = 1;

INSERT INTO sales.OrderItem
(
    OrderID,
    ProductID,
    Quantity,
    UnitPrice
)
SELECT
    @OrderID,
    2,
    2,
    Price
FROM sales.Product
WHERE ProductID = 2;

UPDATE sales.Orders
SET TotalAmount =
(
    SELECT SUM(Quantity * UnitPrice)
    FROM sales.OrderItem
    WHERE OrderID = @OrderID
)
WHERE OrderID = @OrderID;

UPDATE sales.Product
SET StockQuantity = StockQuantity - 1
WHERE ProductID = 1;

UPDATE sales.Product
SET StockQuantity = StockQuantity - 2
WHERE ProductID = 2;

----------------------------------------------------------
-- Customer updates phone number
----------------------------------------------------------

UPDATE sales.Customer
SET Phone='555999999'
WHERE CustomerID=1;

----------------------------------------------------------
-- Order 2
----------------------------------------------------------

DECLARE @OrderID2 INT;

INSERT INTO sales.Orders
(
    CustomerID,
    OrderDate,
    Status,
    TotalAmount
)
VALUES
(
    5,
    GETDATE(),
    'NEW',
    0
);

SET @OrderID2 = SCOPE_IDENTITY();

INSERT INTO sales.OrderItem
(
    OrderID,
    ProductID,
    Quantity,
    UnitPrice
)
SELECT
    @OrderID2,
    5,
    3,
    Price
FROM sales.Product
WHERE ProductID = 5;

UPDATE sales.Product
SET StockQuantity = StockQuantity - 3
WHERE ProductID = 5;

UPDATE sales.Orders
SET TotalAmount =
(
    SELECT SUM(Quantity * UnitPrice)
    FROM sales.OrderItem
    WHERE OrderID = @OrderID2
)
WHERE OrderID = @OrderID2;

----------------------------------------------------------
-- Customer changes order status
----------------------------------------------------------

UPDATE sales.Orders
SET Status='PROCESSING'
WHERE OrderID=@OrderID;

----------------------------------------------------------
-- Delete one order item
----------------------------------------------------------

DELETE
FROM sales.OrderItem
WHERE OrderItemID =
(
    SELECT TOP 1 OrderItemID
    FROM sales.OrderItem
    WHERE OrderID=@OrderID
    ORDER BY OrderItemID
);

----------------------------------------------------------
-- Recalculate total
----------------------------------------------------------

UPDATE sales.Orders
SET TotalAmount =
(
    SELECT ISNULL(SUM(Quantity*UnitPrice),0)
    FROM sales.OrderItem
    WHERE OrderID=@OrderID
)
WHERE OrderID=@OrderID;

PRINT 'Transactions generated successfully.';
GO