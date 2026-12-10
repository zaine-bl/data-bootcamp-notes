{{ config(materialized='ephemeral') }}

select
    re.ride_id,
    re.driver_id,
    re.pickup_zone_id,
    re.dropoff_zone_id,
    re.distance_km,
    re.fare_amount,
    re.requested_at,
    d.rating        as driver_rating,
    {{ rating_band('d.rating') }} as rating_band,     -- cette ligne doit être là
    v.vehicle_id,
    v.vehicle_type
from {{ ref('stg_ride_events') }} re
left join {{ ref('snap_drivers') }} d
    on re.driver_id = d.driver_id
    and d.dbt_valid_to is null          -- uniquement la version COURANTE du chauffeur
left join {{ ref('stg_vehicles') }} v
    on re.driver_id = v.driver_id