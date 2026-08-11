#!/bin/bash

docker exec -it sqlserver \
/opt/mssql-tools18/bin/sqlcmd \
-C \
-S localhost \
-U sa \
-P "Admin123" \
-d RetailDB \
-Q "
SELECT 'Customer' AS TableName, COUNT(*) AS Rows FROM cdc.sales_Customer_CT
UNION ALL
SELECT 'Product', COUNT(*) FROM cdc.sales_Product_CT
UNION ALL
SELECT 'Orders', COUNT(*) FROM cdc.sales_Orders_CT
UNION ALL
SELECT 'OrderItem', COUNT(*) FROM cdc.sales_OrderItem_CT;
"