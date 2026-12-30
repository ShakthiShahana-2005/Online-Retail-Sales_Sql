use retail_sales;
#1
select customers.customer_id,customers.customer_name,coalesce(sum(total_amount),0) as total_spending,count(order_id) as total_orders from customers left join orders
on  customers.customer_id=orders.customer_id
group by customer_id,customer_name
order by total_spending desc;

#2
select products.product_id,products.product_name,count(distinct order_id) as total_orders,coalesce(sum(quantity),0) as total_quantity_sold 
from products left join order_items
on products.product_id=order_items.product_id
group by products.product_id,products.product_name
order by total_quantity_sold desc;

#3
select city,count(distinct order_id) as total_orders,coalesce(sum(total_amount),0) as total_revenue
from customers left join orders
on customers.customer_id=orders.customer_id
group by city
order by total_revenue desc;
select category,sum(order_items.quantity) as total_quantity_sold,sum(order_items.quantity*order_items.unit_price) as total_revenue
from products inner join order_items
on products.product_id=order_items.product_id
group by category
order by total_revenue desc;

