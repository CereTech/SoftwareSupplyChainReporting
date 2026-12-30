# Software Supply Chain Reporting Demo

This is a reporting system for exploring open-source software supply-chain risk in the [Open-Source Supply Chain Risk Graph dataset on Kaggle](https://www.kaggle.com/datasets/darkmatternet/open-source-supply-chain-risk-graph), published by [DarkMatterNet](https://www.kaggle.com/darkmatternet). The dataset includes upstream OSV vulnerability data and deps.dev package and dependency information. See [README_DATASET.md](README_DATASET.md) and [source_manifest.json](source_manifest.json) for provenance and source-specific licensing notes. It uses dbt to shape package, dependency, and vulnerability data into reporting models, then uses Lightdash to explore measures such as package risk, advisory exposure, and dependency graph coverage.

The repository contains the dbt project and the Lightdash dimensions, metrics, charts, and dashboards as code. The screenshots below show the resulting reports.

## Dashboards

### Software supply chain risk overview

![Software supply chain risk overview dashboard](screenshots/supply-chain-risk-overview.png)

### Vulnerability and data coverage

![Vulnerability and data coverage dashboard](screenshots/vulnerability-and-coverage.png)

## What the reports cover

The dbt project includes dimensional models such as <code>fct_package_risk_snapshot</code>, <code>fct_dependency_edge</code>, <code>fct_package_advisory</code>, <code>dim_package</code>, and <code>dim_advisory</code>. Reporting models such as <code>rpt_ecosystem_scorecard</code>, <code>rpt_vulnerable_dependency_footprint</code>, and <code>rpt_collection_coverage</code> provide query-ready views of risk by ecosystem, vulnerable dependencies, and source data coverage.

Lightdash is built on those dbt models. Dimensions and metrics are declared in the dbt YAML files; the charts and dashboards that use them are also versioned in this repository. For example, metrics for sampled package counts, average source risk, mapped high or critical advisories, and dependency graph coverage appear in the dashboards above.

The reports use a point-in-time, risk-focused snapshot from the Kaggle dataset. Run [`scripts/download_dataset.sh`](scripts/download_dataset.sh) to download the seed CSVs locally before building; the data files are not tracked in this repository. The reports describe sampled packages, not an organization's installed applications or historical risk trends. The source <code>risk_score</code> is a prioritization heuristic, not a probability of compromise. The source data and upstream records have their own licensing and attribution terms; see [README_DATASET.md](README_DATASET.md) and [source_manifest.json](source_manifest.json). Please credit DarkMatterNet when reusing the dataset.

The project code and documentation in this repository are licensed under the MIT License (see [LICENSE](LICENSE)). That license does not apply to the third-party dataset files in <code>seeds/</code> or to upstream records included in them. Those files retain their source-specific licensing and attribution terms; see [README_DATASET.md](README_DATASET.md) and [source_manifest.json](source_manifest.json).

## Use this project with SemanticLinks

The reporting stack is code-based from dbt SQL and semantic metadata through Lightdash charts and dashboards. That makes this repository a useful end-to-end example for checking dbt model and column lineage together with Lightdash views, explores, charts, and dashboard relationships.

You do not need to start Lightdash to build the dbt baseline graph. Generate the dbt manifest and catalog locally with DuckDB:

~~~bash
./scripts/download_dataset.sh
uv sync --frozen
uv run dbt build --target duckdb --profiles-dir .
uv run dbt docs generate --target duckdb --profiles-dir .
~~~

This writes <code>target/manifest.json</code> and <code>target/catalog.json</code>. Point SemanticLinks at those artifacts and set the SQL dialect to <code>duckdb</code>. Add the repository's <code>lightdash/</code> directory when you want to parse the checked-in Lightdash definitions; the Lightdash server is not required for that.

To reconstruct the local PostgreSQL and Lightdash setup, follow [SETUP.md](SETUP.md).
