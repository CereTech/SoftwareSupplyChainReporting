select
    ecosystem,
    severity_label,
    is_active,
    has_known_fix,
    count(*) as package_advisory_record_count,
    count(distinct osv_id) as distinct_advisory_count,
    count(distinct package_match_key) as affected_package_count,
    sum(affected_versions_count) as affected_version_record_count
from {{ ref('fct_package_advisory') }}
group by ecosystem, severity_label, is_active, has_known_fix
