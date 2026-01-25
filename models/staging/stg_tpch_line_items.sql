select 
    {{
        dbt_utils.generate_surrogate_key([
            'L_ORDERKEY',
            'L_LINENUMBER'
        ])
    }} as order_item_key,
    L_ORDERKEY as ORDERKEY,
	L_PARTKEY as PARTKEY,
	L_LINENUMBER as LINENUMBER,
	L_QUANTITY as QUANTITY,
	L_EXTENDEDPRICE as EXTENDEDPRICE,
	L_DISCOUNT as DISCOUNT_PERCENTAGE,
	L_TAX AS TAX_RATE,


from
    {{ source("tpch","lineitem")}}