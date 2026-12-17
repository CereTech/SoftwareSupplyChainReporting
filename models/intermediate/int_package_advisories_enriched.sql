select
    osv_id,
    ecosystem,
    package_name,
    {{ package_match_key('ecosystem', 'package_name') }} as package_match_key,
    published_at,
    modified_at,
    withdrawn_at,
    summary,
    aliases,
    severity_label,
    affected_versions_count,
    fixed_versions,
    withdrawn_at is null as is_active,
    fixed_versions is not null as has_known_fix,
    severity_label in ('HIGH', 'CRITICAL') as is_high_or_critical
from {{ ref('stg_vulnerability_package_map') }}
