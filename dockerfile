FROM mysql:8.0

COPY ./Scripts/CreacionTablas.sql /docker-entrypoint-initdb.d/
COPY ./Scripts/Inserts.sql /docker-entrypoint-initdb.d/
COPY ./Scripts/Trigger1.sql /docker-entrypoint-initdb.d/
COPY ./Scripts/Trigger2.sql /docker-entrypoint-initdb.d/
COPY ./Scripts/Trigger3.sql /docker-entrypoint-initdb.d/
COPY ./Scripts/Trigger4.sql /docker-entrypoint-initdb.d/
COPY ./Scripts/Trigger5.sql /docker-entrypoint-initdb.d/