FROM postgres:16-alpine3.22

RUN mkdir -p /docker-entrypoint-initdb.d

COPY database.sql /docker-entrypoint-initdb.d/database.sql

ENV POSTGRES_PASSWORD=chinook!23€
ENV PGDATA=/pg_data
ENV POSTGRES_DB=database

RUN docker-ensure-initdb.sh
