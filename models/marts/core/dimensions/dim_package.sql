select
    ecosystem,
    package_match_key,
    min(package_name) as package_name,
    count(distinct version_id) as observed_version_count,
    bool_or(is_root_package) as is_in_root_package_sample
from {{ ref('int_package_version_catalog') }}
group by ecosystem, package_match_key
