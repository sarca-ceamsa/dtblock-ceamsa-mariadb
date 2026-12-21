FROM mariadb:11.4

COPY src/init.sql /docker-entrypoint-initdb.d/init.sql

USER mysql

EXPOSE 3306

HEALTHCHECK --interval=10s --timeout=5s --retries=5 CMD healthcheck.sh --connect --innodb_initialized
