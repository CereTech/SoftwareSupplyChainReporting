select
    trim(root_version_id) as root_version_id,
    upper(trim(ecosystem)) as ecosystem,
    trim(package_name) as package_name,
    trim(default_version) as default_version,
    {{ safe_cast("nullif(trim(cast(published_at as varchar)), '')", "timestamp") }} as published_at,
    {{ safe_cast("version_count", "integer") }} as version_count,
    {{ safe_cast("lower(trim(cast(is_deprecated as varchar)))", "boolean") }} as is_deprecated,
    nullif(trim(licenses), '') as licenses,
    nullif(trim(source_repository), '') as source_repository,
    {{ safe_cast("osv_advisory_count", "integer") }} as osv_advisory_count,
    {{ safe_cast("osv_high_or_critical_count", "integer") }} as osv_high_or_critical_count,
    {{ safe_cast("unfixed_advisory_count", "integer") }} as unfixed_advisory_count,
    {{ safe_cast("direct_version_advisory_count", "integer") }} as direct_version_advisory_count,
    {{ safe_cast("lower(trim(cast(dependency_graph_available as varchar)))", "boolean") }}
        as dependency_graph_available,
    {{ safe_cast("dependency_node_count", "integer") }} as dependency_node_count,
    {{ safe_cast("dependency_edge_count", "integer") }} as dependency_edge_count,
    {{ safe_cast("direct_dependency_count", "integer") }} as direct_dependency_count,
    {{ safe_cast("transitive_dependency_count", "integer") }} as transitive_dependency_count,
    {{ safe_cast("graph_error_count", "integer") }} as graph_error_count,
    {{ safe_cast("risk_score", "double") }} as risk_score,
    {{ safe_cast("sample_rank_in_ecosystem", "integer") }} as sample_rank_in_ecosystem
from {{ ref('package_risk_snapshot') }}
