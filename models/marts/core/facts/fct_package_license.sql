select
    root_version_id,
    ecosystem,
    package_name,
    package_version,
    license_name
from {{ ref('int_license_assignments') }}
