# dbt model layers

The seven CSV seeds are the raw inputs. Models use four layers:

1. `staging/` cleans names and casts source fields while preserving source meaning.
2. `intermediate/` enriches package, dependency, advisory, and license records and prepares reusable metrics.
3. `marts/core/` contains dimensions and facts with explicit grains.
4. `marts/reports/` contains descriptive, query-ready outputs intended for later Lightdash exploration.

The source is a point-in-time sample. Reports describe sampled package graphs, not an organization's installed applications or historical risk trends. The provided risk score is a prioritization heuristic.
