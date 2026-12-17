with package_metrics as (
    select * from {{ ref('fct_package_risk_snapshot') }}
),
ranked_packages as (
    select
        package_candidates.*,
        dense_rank() over (
            partition by ecosystem
            order by source_risk_score desc nulls last
        ) as computed_priority_rank_within_ecosystem
    from (
        select * from package_metrics
    ) as package_candidates
)

select * from ranked_packages
