select distinct license_name
from {{ ref('int_license_assignments') }}
