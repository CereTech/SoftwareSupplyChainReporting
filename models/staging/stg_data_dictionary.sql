select
    trim("table") as table_name,
    trim("column") as column_name,
    trim(dtype) as data_type,
    description,
    origin
from {{ ref('data_dictionary') }}
