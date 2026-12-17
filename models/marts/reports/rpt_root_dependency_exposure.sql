select
    root_version_id,
    ecosystem,
    package_name,
    default_version,
    source_risk_score,
    vulnerable_dependency_version_count,
    high_or_critical_dependency_version_count,
    dependency_advisory_association_count,
    unfixed_high_or_critical_dependency_advisory_count,
    dependency_graph_available
from {{ ref('fct_package_risk_snapshot') }}
