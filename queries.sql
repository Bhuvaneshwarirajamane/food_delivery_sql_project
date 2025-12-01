Top selling food items
SELECT item_name, SUM(quantity) AS total_orders
FROM order_items
JOIN menu USING(item_id)
GROUP BY item_id
ORDER BY total_orders DESC;

Average rating of restaurants
SELECT restaurant_id, AVG(rating) AS avg_rating
FROM ratings
GROUP BY restaurant_id
ORDER BY avg_rating DESC;

Total revenue per month
SELECT MONTH(order_date) AS month, SUM(total_amount) AS revenue
FROM orders
GROUP BY MONTH(order_date)
ORDER BY month;
