
  create view "indrive_warehouse"."dbt_dev"."stg_drivers__dbt_tmp"
    
    
  as (
    select
    driver_id, driver_name, phone, city, rating ,joined_date
from "indrive_warehouse"."raw"."raw_drivers"
  );