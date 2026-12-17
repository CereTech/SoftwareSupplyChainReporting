select
    root_version_id,
    from_node_index,
    to_node_index,
    requirement,
    from_version_id,
    from_ecosystem,
    from_package_name,
    from_version,
    from_relation,
    to_version_id,
    to_ecosystem,
    to_package_name,
    to_version,
    to_relation
from {{ ref('int_dependency_edges_enriched') }}
