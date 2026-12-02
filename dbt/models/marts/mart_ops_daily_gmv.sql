select
    created_at::date as order_date,
    category,
    buyer_country,
    buyer_segment,
    count(*) as orders,
    count(case when status = 'cancelled' then 1 end) as cancelled_orders,
    count(case when status = 'rejected_at_authentication' then 1 end)
        as authentication_rejections,
    count(case when status = 'returned' then 1 end) as returned_orders,
    round(
        count(case when status = 'cancelled' then 1 end)::numeric
        / nullif(count(*), 0),
        4
    ) as cancellation_rate,
    sum(net_gmv_eur_operational)::numeric(18, 2)
        as net_gmv_eur_operational,
    sum(case when status = 'cancelled' then gmv_eur end)::numeric(18, 2)
        as cancelled_gmv_eur
from {{ ref("fct_orders") }}
group by 1, 2, 3, 4
