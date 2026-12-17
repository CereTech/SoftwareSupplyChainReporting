select
    trim(root_version_id) as root_version_id,
    {{ safe_cast("from_node_index", "integer") }} as from_node_index,
    {{ safe_cast("to_node_index", "integer") }} as to_node_index,
    nullif(trim(requirement), '') as requirement,
    trim(from_version_id) as from_version_id,
    trim(to_version_id) as to_version_id
from {{ ref('dependency_edges') }}
