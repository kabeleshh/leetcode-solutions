select p.product_id, case when sum(u.units) = 0 then 0 else coalesce(round((sum(u.units*p.price)::numeric/sum(u.units)),2),0) end as average_price from Prices p
left join UnitsSold u 
on p.product_id = u.product_id and u.purchase_date >= p.start_date and u.purchase_date <= p.end_date
group by p.product_id;