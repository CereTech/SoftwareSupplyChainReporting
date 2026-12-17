with package_rollup as (
    select
        ecosystem,
        count(*) as calculated_seed_package_count,
        round(cast(avg(risk_score) as numeric), 4) as calculated_mean_risk_score
    from {{ ref('stg_package_risk_snapshot') }}
    group by ecosystem
),
vulnerability_rollup as (
    select ecosystem, count(*) as calculated_vulnerability_package_rows
    from {{ ref('stg_vulnerability_package_map') }}
    group by ecosystem
),
dependency_rollup as (
    select ecosystem, count(*) as calculated_dependency_nodes
    from {{ ref('stg_dependency_nodes') }}
    group by ecosystem
)

select
    source.ecosystem,
    source.seed_package_count as source_seed_package_count,
    packages.calculated_seed_package_count,
    source.mean_risk_score as source_mean_risk_score,
    packages.calculated_mean_risk_score,
    source.vulnerability_package_rows as source_vulnerability_package_rows,
    vulnerabilities.calculated_vulnerability_package_rows,
    source.dependency_nodes as source_dependency_nodes,
    dependencies.calculated_dependency_nodes
from {{ ref('stg_ecosystem_summary') }} as source
left join package_rollup as packages using (ecosystem)
left join vulnerability_rollup as vulnerabilities using (ecosystem)
left join dependency_rollup as dependencies using (ecosystem)
