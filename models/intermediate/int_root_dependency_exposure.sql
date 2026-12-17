select
    node.root_version_id,
    count(distinct node.version_id) filter (
        where advisory.active_advisory_count > 0
    ) as vulnerable_dependency_version_count,
    count(distinct node.version_id) filter (
        where advisory.active_high_advisory_count + advisory.active_critical_advisory_count > 0
    ) as high_or_critical_dependency_version_count,
    sum(coalesce(advisory.active_advisory_count, 0)) as dependency_advisory_association_count,
    sum(coalesce(advisory.active_unfixed_high_or_critical_count, 0))
        as unfixed_high_or_critical_dependency_advisory_count
from {{ ref('stg_dependency_nodes') }} as node
left join {{ ref('int_package_advisory_rollup') }} as advisory
    on node.ecosystem = advisory.ecosystem
    and {{ package_match_key('node.ecosystem', 'node.package_name') }} = advisory.package_match_key
where node.relation <> 'SELF'
group by node.root_version_id
