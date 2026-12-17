select
    upper(trim(ecosystem)) as ecosystem,
    {{ safe_cast("seed_package_count", "integer") }} as seed_package_count,
    {{ safe_cast("mean_risk_score", "double") }} as mean_risk_score,
    {{ safe_cast("vulnerability_package_rows", "integer") }} as vulnerability_package_rows,
    {{ safe_cast("dependency_nodes", "integer") }} as dependency_nodes
from {{ ref('ecosystem_summary') }}
