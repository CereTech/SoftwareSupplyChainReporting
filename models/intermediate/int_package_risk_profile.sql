with snapshot_base as (
    select * from {{ ref('stg_package_risk_snapshot') }}
),
graph_metrics as (
    select * from {{ ref('int_package_graph_rollup') }}
),
package_advisory_metrics as (
    select * from {{ ref('int_package_advisory_rollup') }}
),
root_exposure_metrics as (
    select * from {{ ref('int_root_dependency_exposure') }}
),
joined_profile as (
    select
        snapshot.root_version_id,
        snapshot.ecosystem,
        snapshot.package_name,
        {{ package_match_key('snapshot.ecosystem', 'snapshot.package_name') }} as package_match_key,
        snapshot.default_version,
        snapshot.published_at,
        snapshot.version_count,
        snapshot.is_deprecated,
        snapshot.licenses,
        snapshot.source_repository,
        snapshot.risk_score as source_risk_score,
        snapshot.sample_rank_in_ecosystem,
        snapshot.dependency_graph_available,
        snapshot.osv_advisory_count as source_advisory_count,
        snapshot.osv_high_or_critical_count as source_high_or_critical_advisory_count,
        snapshot.unfixed_advisory_count as source_unfixed_advisory_count,
        snapshot.direct_version_advisory_count,
        snapshot.dependency_node_count as source_dependency_node_count,
        snapshot.dependency_edge_count as source_dependency_edge_count,
        snapshot.direct_dependency_count as source_direct_dependency_count,
        snapshot.transitive_dependency_count as source_transitive_dependency_count,
        snapshot.graph_error_count as source_graph_error_count,
        graph.observed_node_count,
        graph.direct_node_count,
        graph.indirect_node_count,
        graph.bundled_node_count,
        graph.node_error_count,
        graph.observed_edge_count,
        coalesce(advisory.distinct_advisory_count, 0) as mapped_advisory_count,
        coalesce(advisory.active_advisory_count, 0) as active_advisory_count,
        coalesce(advisory.active_high_advisory_count, 0) as active_high_advisory_count,
        coalesce(advisory.active_critical_advisory_count, 0) as active_critical_advisory_count,
        coalesce(advisory.active_unfixed_advisory_count, 0) as active_unfixed_advisory_count,
        coalesce(advisory.active_unfixed_high_or_critical_count, 0)
            as active_unfixed_high_or_critical_count,
        coalesce(exposure.vulnerable_dependency_version_count, 0)
            as vulnerable_dependency_version_count,
        coalesce(exposure.high_or_critical_dependency_version_count, 0)
            as high_or_critical_dependency_version_count,
        coalesce(exposure.dependency_advisory_association_count, 0)
            as dependency_advisory_association_count,
        coalesce(exposure.unfixed_high_or_critical_dependency_advisory_count, 0)
            as unfixed_high_or_critical_dependency_advisory_count
    from snapshot_base as snapshot
    left join graph_metrics as graph using (root_version_id)
    left join package_advisory_metrics as advisory
        on snapshot.ecosystem = advisory.ecosystem
        and {{ package_match_key('snapshot.ecosystem', 'snapshot.package_name') }}
            = advisory.package_match_key
    left join root_exposure_metrics as exposure using (root_version_id)
)

select *
from (
    select * from joined_profile
) as package_profile
