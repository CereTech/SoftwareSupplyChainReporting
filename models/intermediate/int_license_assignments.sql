select distinct
    snapshot.root_version_id,
    snapshot.ecosystem,
    snapshot.package_name,
    snapshot.default_version as package_version,
    trim(license_value) as license_name
from {{ ref('stg_package_risk_snapshot') }} as snapshot
cross join unnest({{ split_string_to_array('snapshot.licenses', "';'") }}) as license_values(license_value)
where nullif(trim(license_value), '') is not null
