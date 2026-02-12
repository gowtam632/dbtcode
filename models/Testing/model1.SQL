 select c.id, count(*) as no_of_orders from customers c, orders o
 where c.id = o.id
group by c.id