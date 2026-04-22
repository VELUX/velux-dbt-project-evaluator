with test_cte as (

    select

        name as data_product,
        model_name as model,
        access as current_access,
        'public' as change_access_to

    from {{ ref('int_data_product_relationships') }}
    where lower(coalesce(access, '')) != 'public'

)

select * from test_cte

{{ filter_exceptions() }}
