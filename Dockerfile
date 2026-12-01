FROM mariadb:11.4

COPY src/init.sql /docker-entrypoint-initdb.d/init.sql

USER mysql

EXPOSE 3306
