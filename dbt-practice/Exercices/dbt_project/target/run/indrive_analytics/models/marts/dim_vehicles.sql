
  
    

  create  table "indrive_warehouse"."dbt_dev"."dim_vehicles__dbt_tmp"
  
  
    as
  
  (
    

select
    vehicle_id, driver_id, make, model, plate_number, vehicle_type
from "indrive_warehouse"."dbt_dev"."stg_vehicles"
  );
  