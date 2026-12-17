select
    ecosystem,
    source_seed_package_count,
    calculated_seed_package_count,
    calculated_seed_package_count - source_seed_package_count as seed_package_count_difference,
    source_mean_risk_score,
    calculated_mean_risk_score,
    calculated_mean_risk_score - source_mean_risk_score as mean_risk_score_difference,
    source_vulnerability_package_rows,
    calculated_vulnerability_package_rows,
    calculated_vulnerability_package_rows - source_vulnerability_package_rows
        as vulnerability_row_count_difference,
    source_dependency_nodes,
    calculated_dependency_nodes,
    calculated_dependency_nodes - source_dependency_nodes as dependency_node_count_difference
from {{ ref('int_ecosystem_reconciliation') }}
