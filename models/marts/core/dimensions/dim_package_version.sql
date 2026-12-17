select
    version_id,
    ecosystem,
    package_name,
    package_match_key,
    version,
    is_root_package
from {{ ref('int_package_version_catalog') }}
