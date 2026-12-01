#!/bin/bash
IMAGE="ceamsa/mariadb:1.0.0"
CONTAINER="ceamsa-mariadb-smoke"

docker run -d --name $CONTAINER \
  -e MARIADB_ROOT_PASSWORD=test \
  -e MARIADB_DATABASE=opcua_data \
  -e MARIADB_USER=opcua \
  -e MARIADB_PASSWORD=test \
  -p 3307:3306 $IMAGE

echo "Esperando a que MariaDB arranque..."
sleep 15

docker exec $CONTAINER mysqladmin ping -h localhost -uopcua -ptest --silent
STATUS=$?

docker stop $CONTAINER && docker rm $CONTAINER

[ $STATUS -eq 0 ] && echo "SMOKE TEST: OK" && exit 0
echo "SMOKE TEST: FALLIDO" && exit 1
