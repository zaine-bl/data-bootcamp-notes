
  create view "indrive_warehouse"."dbt_dev"."stg_zones__dbt_tmp"
    
    
  as (
    select
    zone_id,
    zone_name,
    city
from "indrive_warehouse"."raw"."raw_zones"
  );