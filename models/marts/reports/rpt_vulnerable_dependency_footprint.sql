with active_advisories as (
    select *
    from (
        select * from {{ ref('fct_package_advisory') }}
    ) as advisory_rows
    where is_active
),
dependency_exposure as (
    select
        node.ecosystem,
        node.package_match_key,
        node.package_name,
        node.version,
        node.relation as root_relative_dependency_relation,
        node.root_version_id,
        advisory.osv_id,
        advisory.severity_label
    from {{ ref('fct_dependency_node') }} as node
    inner join active_advisories as advisory
        on node.ecosystem = advisory.ecosystem
        and node.package_match_key = advisory.package_match_key
    where node.relation <> 'SELF'
)

select
    ecosystem,
    package_match_key,
    min(package_name) as package_name,
    version,
    root_relative_dependency_relation,
    count(distinct root_version_id) as sampled_root_package_count,
    count(distinct osv_id) as distinct_active_advisory_count,
    count(distinct root_version_id) filter (
        where severity_label in ('HIGH', 'CRITICAL')
    ) as roots_with_high_or_critical_advisories
from dependency_exposure
group by ecosystem, package_match_key, version, root_relative_dependency_relation
