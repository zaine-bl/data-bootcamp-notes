

with __dbt__cte__int_rides_enriched as (


select
    re.ride_id,
    re.driver_id,
    re.pickup_zone_id,
    re.dropoff_zone_id,
    re.distance_km,
    re.fare_amount,
    re.requested_at,
    d.rating        as driver_rating,
    
    case
        when d.rating is null then 'unknown'
        when d.rating < 4.5 then 'low'
        when d.rating <= 4.8 then 'medium'
        else 'high'
    end
 as rating_band,     -- cette ligne doit être là
    v.vehicle_id,
    v.vehicle_type
from "indrive_warehouse"."dbt_dev"."stg_ride_events" re
left join "indrive_warehouse"."snapshots"."snap_drivers" d
    on re.driver_id = d.driver_id
    and d.dbt_valid_to is null          -- uniquement la version COURANTE du chauffeur
left join "indrive_warehouse"."dbt_dev"."stg_vehicles" v
    on re.driver_id = v.driver_id
) select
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
from __dbt__cte__int_rides_enriched


where requested_at > (select max(requested_at) from "indrive_warehouse"."dbt_dev"."fact_rides")
