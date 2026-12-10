{% snapshot snap_drivers %}

{{
    config(
        target_schema='snapshots',
        unique_key='driver_id',
        strategy='check',
        check_cols=['rating']
    )
}}

select * from {{ source('raw', 'raw_drivers') }}

{% endsnapshot %}