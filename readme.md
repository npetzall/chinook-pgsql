# SchemaSpy Postgresql

Simple example of using SchemaSpy with postgresql.

This is primarely for quickly understanding what SchemaSpy does and what type of output to expect.

Included is the Chinook database.

Source of [chinook.sql](https://github.com/xivSolutions/ChinookDb_Pg_Modified/blob/master/chinook_pg_serial_pk_proper_naming.sql)

## Quick start
Just to make it simple, clone this repository.

Make sure to have a container runtime available that supports the usage of compose.

Make sure you're in the cloned repository and run. 
`docker compose up`

Wait until you see something similare to
```
schemaspy-1  | INFO  - Wrote relationship details of 16 tables/view to directory '/output' in 1 seconds
schemaspy-1 exited with code 0
```

You can go ahead and open http://localhost:8888

You can now view a schemaspy report of the chinook database.

## Dump postgresql for usage with SchemaSpy

You can practice making a dump of the database, this will be a dump without data, SchemaSpy only cares about structure/layout.

If you left docker compose running, you can just open a new terminal and navigate to the repository again, other option is to run `docker compose up -d` so that docker compose runs dettached and we get to continue using the terminal.

What we will do is running the `pg_dump` inside the container running postgre.

`docker compose exec pgsql pg_dump -d database -U postgres --no-owner --schema-only --no-tablespaces --no-acl > database.sql`

This will create a dump with data that is important to schemaspy and without things that might be more sensitive like permissions, ownership, tablespaces and actual data.

If we re-build compose.

`docker compose build`

This will use the replaced database.sql and we can now run.

`docker compose up -d` againa and refresh http://localhost:8888 again and we will se a new report made from the new dump.

Biggest difference, will be that now alla tables will have `-1` rows, since we don't have any information regarding data.

If you want to try out different `pg_dump` arguments, you can list help with `docker compose exec pgsql pg_dump --help` or read [pg_dumps documentation](https://www.postgresql.org/docs/16/app-pgdump.html)

It should be possible to replace `database.sql` with a dump from your own database. Just make sure that `--no-owner` and `--no-acl` is used since it affects, how SchemaSpy is able to run in this docker compose setup.

If you want to change postgres version. You'll need to change the `FROM` image used in `Dockerfile`

## I want to keep my report

You can use the `docker compose cp` command to copy the report from the running `http` container

`docker compose cp http:/output/ ./my_report`  however the report will look like it's a report of a database called database. But other than that it should be fine.