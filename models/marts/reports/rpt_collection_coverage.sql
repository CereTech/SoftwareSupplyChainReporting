with package_coverage as (
    select
        ecosystem,
        count(*) as sampled_root_package_count,
        count(*) filter (where dependency_graph_available) as graph_available_package_count,
        count(*) filter (where not dependency_graph_available) as graph_unavailable_package_count,
        sum(source_graph_error_count) as reported_graph_error_count
    from {{ ref('fct_package_risk_snapshot') }}
    group by ecosystem
),
failure_counts as (
    select ecosystem, count(*) as enrichment_failure_count
    from {{ ref('fct_collection_failure') }}
    group by ecosystem
)

select
    package_coverage.ecosystem,
    package_coverage.sampled_root_package_count,
    package_coverage.graph_available_package_count,
    package_coverage.graph_unavailable_package_count,
    package_coverage.reported_graph_error_count,
    coalesce(failure_counts.enrichment_failure_count, 0) as enrichment_failure_count
from package_coverage
left join failure_counts using (ecosystem)
