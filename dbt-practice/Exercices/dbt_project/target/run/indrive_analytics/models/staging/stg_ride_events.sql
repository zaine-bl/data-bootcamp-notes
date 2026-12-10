
  create view "indrive_warehouse"."dbt_dev"."stg_ride_events__dbt_tmp"
    
    
  as (
    select
    ride_id,driver_id,pickup_zone_id,dropoff_zone_id,distance_km,fare_amount,requested_at
from "indrive_warehouse"."raw"."raw_ride_events"
where requested_at >= '2026-01-01'
  );