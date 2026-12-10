
      -- back compat for old kwarg name
  
  
        
            
            
            
            
        
    

    

    merge into "indrive_warehouse"."dbt_dev"."fact_rides" as DBT_INTERNAL_DEST
        using "fact_rides__dbt_tmp160244732001" as DBT_INTERNAL_SOURCE
        on ((DBT_INTERNAL_SOURCE.ride_id = DBT_INTERNAL_DEST.ride_id))

    
    when matched then update set
        "ride_id" = DBT_INTERNAL_SOURCE."ride_id","driver_id" = DBT_INTERNAL_SOURCE."driver_id","pickup_zone_id" = DBT_INTERNAL_SOURCE."pickup_zone_id","dropoff_zone_id" = DBT_INTERNAL_SOURCE."dropoff_zone_id","vehicle_id" = DBT_INTERNAL_SOURCE."vehicle_id","distance_km" = DBT_INTERNAL_SOURCE."distance_km","fare_amount" = DBT_INTERNAL_SOURCE."fare_amount","driver_rating" = DBT_INTERNAL_SOURCE."driver_rating","rating_band" = DBT_INTERNAL_SOURCE."rating_band","requested_at" = DBT_INTERNAL_SOURCE."requested_at"
    

    when not matched then insert
        ("ride_id", "driver_id", "pickup_zone_id", "dropoff_zone_id", "vehicle_id", "distance_km", "fare_amount", "driver_rating", "rating_band", "requested_at")
    values
        ("ride_id", "driver_id", "pickup_zone_id", "dropoff_zone_id", "vehicle_id", "distance_km", "fare_amount", "driver_rating", "rating_band", "requested_at")


  