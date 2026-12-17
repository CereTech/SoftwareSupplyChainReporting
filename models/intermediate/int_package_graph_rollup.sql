with node_rollup as (
    select
        root_version_id,
        count(*) as observed_node_count,
        count(*) filter (where relation = 'SELF') as self_node_count,
        count(*) filter (where relation = 'DIRECT') as direct_node_count,
        count(*) filter (where relation = 'INDIRECT') as indirect_node_count,
        count(*) filter (where bundled) as bundled_node_count,
        sum(node_error_count) as node_error_count
    from {{ ref('stg_dependency_nodes') }}
    group by root_version_id
),
edge_rollup as (
    select root_version_id, count(*) as observed_edge_count
    from {{ ref('stg_dependency_edges') }}
    group by root_version_id
)

select
    snapshot.root_version_id,
    coalesce(nodes.observed_node_count, 0) as observed_node_count,
    coalesce(nodes.self_node_count, 0) as self_node_count,
    coalesce(nodes.direct_node_count, 0) as direct_node_count,
    coalesce(nodes.indirect_node_count, 0) as indirect_node_count,
    coalesce(nodes.bundled_node_count, 0) as bundled_node_count,
    coalesce(nodes.node_error_count, 0) as node_error_count,
    coalesce(edges.observed_edge_count, 0) as observed_edge_count
from {{ ref('stg_package_risk_snapshot') }} as snapshot
left join node_rollup as nodes using (root_version_id)
left join edge_rollup as edges using (root_version_id)
