with test_cte as (

    select

        model_name as model,
        config_schema as model_schema,
        name as change_schema_to

    from {{ ref('int_data_product_relationships') }}
    where lower(name) <> lower(config_schema)
    or config_schema is null

)

select * from test_cte

{{ filter_exceptions() }}