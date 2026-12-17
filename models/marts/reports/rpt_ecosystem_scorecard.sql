with package_metrics as (
    select * from {{ ref('fct_package_risk_snapshot') }}
),
ecosystem_rollup as (
    select
        ecosystem,
        count(*) as sampled_root_package_count,
        avg(source_risk_score) as average_source_risk_score,
        max(source_risk_score) as maximum_source_risk_score,
        sum(source_high_or_critical_advisory_count) as source_high_or_critical_advisory_count,
        sum(active_high_advisory_count + active_critical_advisory_count)
            as mapped_active_high_or_critical_advisory_count,
        sum(active_high_advisory_count + active_critical_advisory_count)
            - sum(source_high_or_critical_advisory_count)
            as source_vs_mapped_high_or_critical_count_difference,
        sum(source_unfixed_advisory_count) as source_unfixed_advisory_count,
        avg(source_direct_dependency_count) as average_direct_dependency_count,
        avg(source_transitive_dependency_count) as average_transitive_dependency_count,
        count(*) filter (where is_deprecated) as deprecated_root_package_count,
        count(*) filter (where dependency_graph_available)
            as packages_with_dependency_graph_count
    from (
        select * from package_metrics
    ) as package_rows
    group by ecosystem
)

select * from ecosystem_rollup
