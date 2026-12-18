# Software Supply Chain Reporting Demo

A dbt reporting project built from the CSVs in the supplied software supply-chain risk dataset. Docker Compose runs PostgreSQL as the warehouse, dbt to build the models, and Lightdash for exploration. A DuckDB profile remains available for switching back later.

## Example data and attribution

This project models a point-in-time snapshot of open-source software supply-chain risk. The source data covers packages and versions, dependency graph nodes and edges, vulnerability and advisory mappings, ecosystem summaries, and collection failures. The dbt project shapes these CSVs into reporting models for package risk, advisory exposure, dependency coverage, and licenses, which are explored in Lightdash.

The data is based on [Open-Source Supply Chain Risk Graph by DarkMatterNet on Kaggle](https://www.kaggle.com/datasets/darkmatternet/open-source-supply-chain-risk-graph). The underlying data includes OSV vulnerability records and deps.dev package and dependency information. This repository uses a reduced sample for faster local builds. Please credit DarkMatterNet as the Kaggle dataset author and retain upstream attributions. For provenance and source-specific licensing notes, see [README_DATASET.md](README_DATASET.md) and [source_manifest.json](source_manifest.json).

## Requirements

- [Docker Compose](https://docs.docker.com/compose/)

## Run

```bash
docker compose up -d --build
```

This starts PostgreSQL, loads the CSV seeds, builds all dbt models, starts RustFS for Lightdash object storage, and then starts Lightdash at <http://localhost:8080>. The warehouse and Lightdash application metadata use separate databases in the same PostgreSQL service. Data is persisted in Docker volumes. To rebuild after changing models, run `docker compose run --rm dbt`; use `docker compose down -v` to remove the local databases and object storage and start from scratch.

On first open, create the Lightdash owner account at <http://localhost:8080>. The dbt project is mounted in the Lightdash container at `/usr/app/dbt`, and the container has the PostgreSQL profile available. After signing in, deploy the local dbt project from a terminal with:

```bash
docker compose exec lightdash lightdash login http://localhost:8080 --email <your-lightdash-email>
docker compose exec lightdash lightdash deploy --create software-supply-chain --project-dir /usr/app/dbt --profiles-dir /usr/app/dbt --target postgres --target-path /tmp/lightdash-dbt-target --use-dbt-list=false --assume-yes
```

The login command prompts for your password. This creates a Lightdash project from the mounted dbt project and uses the warehouse profile configured for the Compose network.

Copy `.env.example` to `.env` to override local development credentials and ports. These defaults are for local development only. RustFS's S3 API is available at port 9000 and its console at port 9001 by default.

To run dbt directly on the host instead, install Python 3.12+ and uv, run `uv sync`, then `uv run dbt build --target postgres --profiles-dir .`. To switch back to DuckDB, use `uv run dbt build --target duckdb --profiles-dir .`.

## Model layers

- `seeds/`: raw CSV inputs.
- `models/staging/`: typed source-facing views.
- `models/intermediate/`: reusable package, advisory, license, and dependency transformations.
- `models/marts/core/`: dimensional facts and dimensions.
- `models/marts/reports/`: descriptive report tables with Lightdash dimensions and metrics.

There are 39 dbt models covering package prioritization, advisory backlog, dependency exposure, license distribution, deprecated packages, collection coverage, and source reconciliation. Several models use CTEs and nested subqueries to carry column lineage through SQL scopes.


## Lightdash dashboards

### Software supply chain risk overview

![Software supply chain risk overview](screenshots/supply-chain-risk-overview.png)

### Vulnerability and data coverage

![Vulnerability and data coverage](screenshots/vulnerability-and-coverage.png)

The large seed files are trimmed for faster local iteration. Package snapshots retain a deterministic sample of root packages, their dependency nodes and edges are kept together, and vulnerability mappings are limited to packages in that sample. The original source archive remains in `supply_chain_data.zip`.

The dataset includes CSV and Parquet versions of some tables. The CSV files are loaded as dbt seeds; the Parquet files are not loaded. Reports describe the sampled root packages in this dataset, not an organization's installed applications or historical risk trends. `risk_score` is a prioritization heuristic from the dataset, not a probability of compromise. Consult `README_DATASET.md` and the source manifest for data provenance and licensing details.
