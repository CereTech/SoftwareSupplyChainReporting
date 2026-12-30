# Open-Source Software Supply-Chain Risk Graph

This dataset was published on Kaggle by [DarkMatterNet](https://www.kaggle.com/darkmatternet): [Open-Source Supply Chain Risk Graph](https://www.kaggle.com/datasets/darkmatternet/open-source-supply-chain-risk-graph). Please credit DarkMatterNet when reusing the dataset. The included deps.dev and OSV-derived records retain their own source-specific licensing and attribution terms; see [`source_manifest.json`](source_manifest.json) for provenance.

The CSV files are downloaded into `seeds/` for local builds with [`scripts/download_dataset.sh`](scripts/download_dataset.sh); they are not checked into this repository.

This reproducible risk-focused snapshot contains 274 enriched root packages and 286,909 OSV package-advisory rows across seven ecosystems. Resolved dependency graphs are provided only for npm, Cargo, Maven, and PyPI, matching deps.dev endpoint coverage.

`risk_score` is a transparent prioritization heuristic, not exploitability or probability of compromise. License strings are informational metadata, not legal advice. Collection failures remain visible in `collection_failures.csv`.
