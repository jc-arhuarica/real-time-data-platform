#!/bin/bash
set -e

echo "========================================"
echo "Initializing SQL Server"
echo "========================================"

for file in /sql/init/*.sql
do
    echo ""
    echo "Executing: $(basename "$file")"

    /opt/mssql-tools18/bin/sqlcmd \
        -C \
        -S localhost \
        -U sa \
        -P "$SA_PASSWORD" \
        -i "$file"

done

echo ""
echo "Initialization completed."