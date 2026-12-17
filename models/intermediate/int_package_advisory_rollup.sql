select
    ecosystem,
    package_match_key,
    min(package_name) as package_name,
    count(*) as package_advisory_row_count,
    count(distinct osv_id) as distinct_advisory_count,
    count(distinct osv_id) filter (where is_active) as active_advisory_count,
    count(distinct osv_id) filter (where is_active and severity_label = 'HIGH')
        as active_high_advisory_count,
    count(distinct osv_id) filter (where is_active and severity_label = 'CRITICAL')
        as active_critical_advisory_count,
    count(distinct osv_id) filter (where is_active and not has_known_fix)
        as active_unfixed_advisory_count,
    count(distinct osv_id) filter (where is_active and is_high_or_critical and not has_known_fix)
        as active_unfixed_high_or_critical_count
from {{ ref('int_package_advisories_enriched') }}
group by ecosystem, package_match_key
