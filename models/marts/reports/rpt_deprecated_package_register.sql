select
    ecosystem,
    package_name,
    default_version,
    version_count,
    source_risk_score,
    source_advisory_count,
    source_high_or_critical_advisory_count,
    source_repository
from {{ ref('fct_package_risk_snapshot') }}
where is_deprecated
