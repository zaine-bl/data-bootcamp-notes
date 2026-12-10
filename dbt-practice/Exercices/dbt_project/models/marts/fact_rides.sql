{{
    config(
        materialized='incremental',
        unique_key='ride_id',
        incremental_strategy='merge'
    )
}}

select
    ride_id,
    driver_id,
    pickup_zone_id,
    dropoff_zone_id,
    vehicle_id,
    distance_km,
    fare_amount,
    driver_rating,
    rating_band,
    requested_at
from {{ ref('int_rides_enriched') }}

{% if is_incremental() %}
where requested_at > (select max(requested_at) from {{ this }})
{% endif %}