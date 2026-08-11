#!/bin/bash
set -e

/opt/mssql/bin/sqlservr &

/docker-init/wait-for-sqlserver.sh

/docker-init/initialize-db.sh

wait