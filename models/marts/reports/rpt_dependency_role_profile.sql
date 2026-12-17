select
    root_version_id,
    ecosystem,
    relation,
    count(*) as dependency_node_count,
    count(*) filter (where bundled) as bundled_node_count,
    sum(node_error_count) as node_error_count
from {{ ref('fct_dependency_node') }}
group by root_version_id, ecosystem, relation
