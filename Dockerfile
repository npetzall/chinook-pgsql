FROM postgres:16-alpine3.22

RUN mkdir -p /docker-entrypoint-initdb.d

COPY chinook.sql /docker-entrypoint-initdb.d/chinook.sql

ENV POSTGRES_PASSWORD=chinook!23€
ENV PGDATA=/pg_data
ENV POSTGRES_DB=chinook

RUN docker-ensure-initdb.sh
