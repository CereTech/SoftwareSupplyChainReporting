select
    trim(root_version_id) as root_version_id,
    {{ safe_cast("node_index", "integer") }} as node_index,
    trim(version_id) as version_id,
    trim(ecosystem) as ecosystem,
    trim(package_name) as package_name,
    trim(version) as version,
    upper(trim(relation)) as relation,
    {{ safe_cast("lower(trim(cast(bundled as varchar)))", "boolean") }} as bundled,
    {{ safe_cast("node_error_count", "integer") }} as node_error_count
from {{ ref('dependency_nodes') }}
