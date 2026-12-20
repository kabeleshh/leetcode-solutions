with a as (select product_id, coalesce(store1,0) as price from Products), b as (select product_id, coalesce(store2,0) as price from Products), c as (select product_id, coalesce(store3,0) as price from Products)

select product_id, 'store1' as store, price from a
where price > 0
union all
select product_id, 'store2' as store, price from b
where price > 0
union all
select product_id, 'store3' as store, price from c
where price > 0;