# Reconstruct the local reporting setup

This guide starts the PostgreSQL warehouse and Lightdash application used for the dashboard screenshots. For a SemanticLinks dbt baseline, you can skip this setup and use the DuckDB build and catalog commands in [README.md](README.md).

## Requirements

- Docker Compose
- `curl` and `unzip` for downloading the Kaggle seed data
- For running dbt directly on the host: Python 3.12+ and [uv](https://docs.astral.sh/uv/)

## Start with Docker Compose

Create a local `.env` file and generate unique credentials for PostgreSQL, Lightdash, and RustFS:

~~~bash
cp .env.example .env
sed -i "s/^POSTGRES_PASSWORD=.*/POSTGRES_PASSWORD=$(openssl rand -hex 24)/" .env
sed -i "s/^LIGHTDASH_SECRET=.*/LIGHTDASH_SECRET=$(openssl rand -hex 32)/" .env
sed -i "s/^RUSTFS_ACCESS_KEY=.*/RUSTFS_ACCESS_KEY=$(openssl rand -hex 16)/" .env
sed -i "s/^RUSTFS_SECRET_KEY=.*/RUSTFS_SECRET_KEY=$(openssl rand -hex 32)/" .env
~~~

Docker Compose requires these values and will stop with an error if any are missing. `.env` is ignored by Git; keep the generated values private.

Install `curl` and `unzip`, then download the seed CSVs from Kaggle:

~~~bash
./scripts/download_dataset.sh
~~~

The script downloads the dataset archive with `curl`, extracts the seven CSV files dbt uses into `seeds/`, and removes its temporary files. Downloaded CSVs are ignored by Git. You do not need the Kaggle CLI.

Then start the stack:

~~~bash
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
