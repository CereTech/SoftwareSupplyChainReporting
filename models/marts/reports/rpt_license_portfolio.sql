select
    license.license_name,
    count(distinct license.root_version_id) as sampled_package_count,
    avg(snapshot.source_risk_score) as average_source_risk_score,
    count(distinct license.root_version_id) filter (where snapshot.is_deprecated)
        as deprecated_package_count
from {{ ref('fct_package_license') }} as license
left join {{ ref('fct_package_risk_snapshot') }} as snapshot
    using (root_version_id)
group by license.license_name
