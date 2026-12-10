
      update "indrive_warehouse"."snapshots"."snap_drivers"
    set dbt_valid_to = DBT_INTERNAL_SOURCE.dbt_valid_to
    from "snap_drivers__dbt_tmp155052960179" as DBT_INTERNAL_SOURCE
    where DBT_INTERNAL_SOURCE.dbt_scd_id::text = "indrive_warehouse"."snapshots"."snap_drivers".dbt_scd_id::text
      and DBT_INTERNAL_SOURCE.dbt_change_type::text in ('update'::text, 'delete'::text)
      
        and "indrive_warehouse"."snapshots"."snap_drivers".dbt_valid_to is null;
      


    insert into "indrive_warehouse"."snapshots"."snap_drivers" ("driver_id", "driver_name", "phone", "city", "rating", "joined_date", "dbt_updated_at", "dbt_valid_from", "dbt_valid_to", "dbt_scd_id")
    select DBT_INTERNAL_SOURCE."driver_id",DBT_INTERNAL_SOURCE."driver_name",DBT_INTERNAL_SOURCE."phone",DBT_INTERNAL_SOURCE."city",DBT_INTERNAL_SOURCE."rating",DBT_INTERNAL_SOURCE."joined_date",DBT_INTERNAL_SOURCE."dbt_updated_at",DBT_INTERNAL_SOURCE."dbt_valid_from",DBT_INTERNAL_SOURCE."dbt_valid_to",DBT_INTERNAL_SOURCE."dbt_scd_id"
    from "snap_drivers__dbt_tmp155052960179" as DBT_INTERNAL_SOURCE
    where DBT_INTERNAL_SOURCE.dbt_change_type::text = 'insert'::text;

  