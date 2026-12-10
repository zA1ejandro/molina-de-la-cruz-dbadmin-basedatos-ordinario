FROM mysql:8.0

COPY ./Scripts/CreacionTablas.sql /docker-entrypoint-initdb.d/
COPY ./Scripts/Inserts.sql /docker-entrypoint-initdb.d/