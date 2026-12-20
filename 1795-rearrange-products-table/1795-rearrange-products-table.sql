with a as (select product_id, store1 as price from Products), b as (select product_id, store2 as price from Products), c as (select product_id, store3 as price from Products)

select product_id, 'store1' as store, price from a
where price is not null
union all
select product_id, 'store2' as store, price from b
where price is not null
union all
select product_id, 'store3' as store, price from c
where price is not null;