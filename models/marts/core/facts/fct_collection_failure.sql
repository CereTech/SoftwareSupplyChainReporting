select ecosystem, package_name, stage, error
from {{ ref('stg_collection_failures') }}
