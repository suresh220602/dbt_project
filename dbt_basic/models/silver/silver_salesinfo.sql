with sales as
(
    select
    sales_id,
    {{addition('gross_amount', 'discount_amount')}} as total_amount,
    store_sk,
    product_sk,
    customer_sk

    from {{ ref('bronze_sales') }}
),
store as
(
    select
    store_sk,
    store_name,
    city

    from  {{ref('bronze_store')}}
),
product as
(
    select
    product_sk,
    product_name,
    category

    from {{ref('bronze_product')}}
),
customer as
(
    select
    customer_sk,
    gender

    from {{ref('bronze_customer')}}
),
final as (
    select
        sales.sales_id,
        sales.total_amount,
        store.store_name,
        store.city,
        product.product_name,
        product.category,
        customer.gender

        from sales
        join store on sales.store_sk = store.store_sk
        join product on sales.product_sk = product.product_sk
        join customer on sales.customer_sk = customer.customer_sk
)


select
    store_name,
    round(sum(total_amount), 2) as total_sales,
    city,
    product_name,
    category
from final
group by
    store_name,
    city,
    product_name,
    category
order by
    total_sales desc