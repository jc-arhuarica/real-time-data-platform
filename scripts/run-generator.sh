#!/bin/bash

set -e

docker exec -i sqlserver \
/opt/mssql-tools18/bin/sqlcmd \
-C \
-S localhost \
-U sa \
-P "Admin123" \
-d RetailDB \
-i /sql/generator/generate_transactions.sql