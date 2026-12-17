select
    osv_id,
    min(summary) as summary,
    min(aliases) as aliases,
    min(severity_label) as severity_label,
    min(published_at) as published_at,
    max(modified_at) as last_modified_at,
    max(withdrawn_at) as withdrawn_at,
    count(distinct (ecosystem, package_match_key)) as affected_package_count
from {{ ref('int_package_advisories_enriched') }}
group by osv_id
