# Reconstruct the local reporting setup

This guide starts the PostgreSQL warehouse and Lightdash application used for the dashboard screenshots. For a SemanticLinks dbt baseline, you can skip this setup and use the DuckDB build and catalog commands in [README.md](README.md).

## Requirements

- Docker Compose
- For running dbt directly on the host: Python 3.12+ and [uv](https://docs.astral.sh/uv/)

## Start with Docker Compose

Copy .env.example to .env if you want to override the local development settings, then start the stack:

~~~bash
cp .env.example .env
docker compose up -d --build
~~~

Compose starts PostgreSQL, runs the dbt seed and build step, starts RustFS for Lightdash object storage, then starts Lightdash at <http://localhost:8080>. The warehouse and Lightdash application metadata use separate databases in the same PostgreSQL service. Data is persisted in Docker volumes.

On first open, create the Lightdash owner account. Then authenticate the Lightdash CLI and deploy this dbt project:

~~~bash
docker compose exec lightdash lightdash login http://localhost:8080 --email <your-lightdash-email>
docker compose exec lightdash lightdash deploy --create software-supply-chain --project-dir /usr/app/dbt --profiles-dir /usr/app/dbt --target postgres --target-path /tmp/lightdash-dbt-target --use-dbt-list=false --assume-yes
~~~

The login command prompts for your password. The project is mounted into the Lightdash container at /usr/app/dbt, with the PostgreSQL profile available to the container.

To rebuild dbt after changing models, run:

~~~bash
docker compose run --rm dbt
~~~

Stop the services with docker compose down. To remove the local databases and object storage and start from scratch, run docker compose down -v.

## Run dbt on the host

Use the locked project environment:

~~~bash
uv sync --frozen
~~~

Build the quick local DuckDB target and its artifacts:

~~~bash
uv run dbt build --target duckdb --profiles-dir .
uv run dbt docs generate --target duckdb --profiles-dir .
~~~

The DuckDB database is software_supply_chain.duckdb; dbt writes its manifest and catalog to target/manifest.json and target/catalog.json.

The PostgreSQL target is also available. Start the Compose PostgreSQL service, then run:

~~~bash
docker compose up -d postgres
uv run dbt build --target postgres --profiles-dir .
uv run dbt docs generate --target postgres --profiles-dir .
~~~

PostgreSQL connection values can be overridden with DBT_POSTGRES_HOST, DBT_POSTGRES_PORT, DBT_POSTGRES_USER, DBT_POSTGRES_PASSWORD, and DBT_POSTGRES_DATABASE.
