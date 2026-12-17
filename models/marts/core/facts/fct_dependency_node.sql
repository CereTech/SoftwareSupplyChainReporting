select
    node.root_version_id,
    node.node_index,
    node.version_id,
    node.ecosystem,
    node.package_name,
    {{ package_match_key('node.ecosystem', 'node.package_name') }} as package_match_key,
    node.version,
    node.relation,
    node.bundled,
    node.node_error_count
from {{ ref('stg_dependency_nodes') }} as node
