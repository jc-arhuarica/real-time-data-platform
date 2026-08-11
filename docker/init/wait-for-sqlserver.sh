#!/bin/bash
set -e

echo "Waiting for SQL Server..."

until /opt/mssql-tools18/bin/sqlcmd \
    -C \
    -S localhost \
    -U sa \
    -P "$SA_PASSWORD" \
    -Q "SELECT 1" >/dev/null 2>&1
do
    sleep 5
done

echo "SQL Server is ready."