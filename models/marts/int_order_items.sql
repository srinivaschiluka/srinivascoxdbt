{{       config(materialized = 'table')
}}

select 
    lineitems.order_item_key,
    lineitems.PARTKEY,
    lineitems.LINENUMBER,
    orders.ORDERKEY,
    lineitems.EXTENDEDPRICE,
    orders.CUSTKEY,
    orders.ORDERDATE,
    {{discount_amount('lineitems.EXTENDEDPRICE','lineitems.DISCOUNT_PERCENTAGE')}} as item_discount_amount
from
    {{ ref("stg_tpch_orders")}} as orders
join
    {{ ref("stg_tpch_line_items")}} as lineitems 
        on orders.ORDERKEY = lineitems.ORDERKEY
order by 
    orders.ORDERDATE        