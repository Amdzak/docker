#!/bin/bash

# Start SQL Server
/opt/mssql/bin/sqlservr &

echo "Waiting SQL Server start..."

sleep 20

echo "Running init.sql..."

/opt/mssql-tools18/bin/sqlcmd \
-S localhost \
-U sa \
-P 'Ec3ntrix@2026' \
-C \
-i /init.sql

wait
