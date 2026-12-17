with package_versions as (
    select
        root_version_id as version_id,
        ecosystem,
        package_name,
        default_version as version,
        true as is_root_package
    from {{ ref('stg_package_risk_snapshot') }}

    union all

    select
        version_id,
        ecosystem,
        package_name,
        version,
        false as is_root_package
    from {{ ref('stg_dependency_nodes') }}
)

select
    version_id,
    ecosystem,
    package_name,
    {{ package_match_key('ecosystem', 'package_name') }} as package_match_key,
    version,
    bool_or(is_root_package) as is_root_package
from package_versions
group by version_id, ecosystem, package_name, version
