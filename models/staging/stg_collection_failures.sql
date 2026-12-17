select
    trim(ecosystem) as ecosystem,
    trim(package_name) as package_name,
    trim(stage) as stage,
    error
from {{ ref('collection_failures') }}
