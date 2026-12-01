FROM mariadb:10.8

COPY src/init.sql /docker-entrypoint-initdb.d/init.sql

EXPOSE 3306
