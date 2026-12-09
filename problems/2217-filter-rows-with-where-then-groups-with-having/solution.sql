select customer_id, count(order_id),sum(amount)
from orders where status = 'completed'
GROUP BY customer_id
HAVING COUNT(order_id)>=2
AND SUM(amount) >= 100;


