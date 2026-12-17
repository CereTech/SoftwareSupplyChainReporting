with source_files as (
    select * from (values
        ('collection_failures.csv'),
        ('data_dictionary.csv'),
        ('dependency_edges.csv'),
        ('dependency_nodes.csv'),
        ('ecosystem_summary.csv'),
        ('package_risk_snapshot.csv'),
        ('vulnerability_package_map.csv')
    ) as files(source_file)
),
dictionary_summary as (
    select
        table_name as source_file,
        count(*) as documented_column_count,
        count(distinct origin) as source_origin_count,
        string_agg(column_name, ', ' order by column_name) as documented_columns
    from {{ ref('stg_data_dictionary') }}
    group by table_name
)

select
    source_files.source_file,
    coalesce(dictionary_summary.documented_column_count, 0) as documented_column_count,
    coalesce(dictionary_summary.source_origin_count, 0) as source_origin_count,
    dictionary_summary.documented_columns,
    dictionary_summary.source_file is not null as has_dictionary_entries
from source_files
left join dictionary_summary using (source_file)
