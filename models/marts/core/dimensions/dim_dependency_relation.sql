select distinct relation
from {{ ref('stg_dependency_nodes') }}
