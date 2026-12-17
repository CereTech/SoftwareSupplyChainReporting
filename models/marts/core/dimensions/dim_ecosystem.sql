select distinct ecosystem
from {{ ref('stg_package_risk_snapshot') }}
union
select distinct ecosystem
from {{ ref('stg_vulnerability_package_map') }}
union
select distinct ecosystem
from {{ ref('stg_dependency_nodes') }}
