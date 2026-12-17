select
    edge.root_version_id,
    edge.from_node_index,
    edge.to_node_index,
    edge.requirement,
    edge.from_version_id,
    from_node.ecosystem as from_ecosystem,
    from_node.package_name as from_package_name,
    from_node.version as from_version,
    from_node.relation as from_relation,
    edge.to_version_id,
    to_node.ecosystem as to_ecosystem,
    to_node.package_name as to_package_name,
    to_node.version as to_version,
    to_node.relation as to_relation
from {{ ref('stg_dependency_edges') }} as edge
left join {{ ref('stg_dependency_nodes') }} as from_node
    on edge.root_version_id = from_node.root_version_id
    and edge.from_node_index = from_node.node_index
left join {{ ref('stg_dependency_nodes') }} as to_node
    on edge.root_version_id = to_node.root_version_id
    and edge.to_node_index = to_node.node_index
