select
    osv_id,
    ecosystem,
    package_name,
    package_match_key,
    published_at,
    modified_at,
    withdrawn_at,
    summary,
    aliases,
    severity_label,
    affected_versions_count,
    fixed_versions,
    is_active,
    has_known_fix,
    is_high_or_critical
from {{ ref('int_package_advisories_enriched') }}
