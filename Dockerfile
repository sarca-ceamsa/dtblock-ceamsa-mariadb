FROM mariadb:10.8

COPY src/init.sql /docker-entrypoint-initdb.d/init.sql

USER mysql

EXPOSE 3306
