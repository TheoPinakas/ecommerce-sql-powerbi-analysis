
-- PROJECT 2: E-commerce Sales & Customer Analysis

-- Mission 1: Total Revenue
SELECT SUM(unit_price * quantity) AS total_revenue
FROM order_items;


-- Mission 2: Total Units Sold
SELECT SUM(quantity) AS total_units_sold
FROM order_items;


-- Mission 3: Total Orders
SELECT COUNT(order_id) AS total_orders
FROM orders;


-- Mission 4: Average Order Value
SELECT ROUND(
    SUM(unit_price * quantity) / COUNT(DISTINCT order_id), 2
) AS aov
FROM order_items;


-- Mission 5: Unique Purchasing Customers
SELECT COUNT(DISTINCT customer_id) AS unique_customers
FROM orders;


-- Mission 6: Average Orders per Customer
SELECT ROUND(
    COUNT(DISTINCT order_id)::NUMERIC /
    COUNT(DISTINCT customer_id), 2)
AS average_orders_per_customer
FROM orders;

-- Mission 7: Revenue per Product

SELECT SUM(unit_price * quantity) AS revenue
FROM order_items
GROUP BY product_id  ;

-- Mission 8: Top 5 Products by Revenue

SELECT products.product_name,
       SUM(order_items.quantity * order_items.unit_price) AS revenue
FROM order_items
JOIN products
ON order_items.product_id = products.product_id
GROUP BY products.product_id, products.product_name
ORDER BY revenue DESC
LIMIT 5;

-- Mission 9: Revenue by Category

SELECT products.category , 
	SUM(order_items.quantity * order_items.unit_price) AS revenue
FROM order_items
JOIN products
ON order_items.product_id = products.product_id
GROUP BY products.category
ORDER BY revenue DESC;

-- Mission 10: Top 5 products by Quantity Sold

SELECT products.product_name , 
	SUM(order_items.quantity) AS top_quantity
FROM order_items
JOIN products
ON order_items.product_id = products.product_id
GROUP BY products.product_name
ORDER BY top_quantity DESC
LIMIT 5;

-- Mission 11: Total Gross Profit

SELECT  
	SUM((order_items.unit_price - products.unit_cost) * order_items.quantity  )
	AS gross_profit
FROM order_items
JOIN products
ON order_items.product_id = products.product_id 
;

-- Mission 12: Gross Profit by Category

SELECT products.category,
	SUM((order_items.unit_price - products.unit_cost) * order_items.quantity  )
	AS gross_profit
FROM order_items
JOIN products 
ON order_items.product_id = products.product_id
GROUP BY products.category
ORDER BY gross_profit DESC ;

-- Mission 13: Gross Profit Margin by Category

SELECT products.category,
	ROUND((SUM((order_items.unit_price - products.unit_cost) * order_items.quantity) * 100 ) / 
	SUM(order_items.quantity * order_items.unit_price),2)
	AS gross_profit_margin
FROM order_items
JOIN products
ON order_items.product_id = products.product_id
GROUP BY products.category
ORDER BY gross_profit_margin DESC ;

-- Mission 14: Monthly Revenue

SELECT DATE_TRUNC('month',order_date) AS month,
	SUM(unit_price * quantity) AS monthly_revenue
FROM order_items
JOIN orders
ON order_items.order_id = orders.order_id 
GROUP BY month
ORDER BY month ASC
;

-- Mission 15: Yearly Revenue Growth

SELECT EXTRACT(year FROM order_date) AS year,
	SUM(unit_price * quantity) AS yearly_revenue
FROM order_items
JOIN orders
ON order_items.order_id = orders.order_id
GROUP BY year
ORDER BY year asc;

-- Mission 16: Top 10 Customers by Revenue

SELECT SUM(revenue_per_customer) AS top_10_revenue
FROM(
	SELECT customers.customer_id,
		SUM(unit_price * quantity) AS revenue_per_customer
	FROM customers
	JOIN orders
	ON customers.customer_id = orders.customer_id
	JOIN order_items
	ON orders.order_id = order_items.order_id
	GROUP BY customers.customer_name , customers.customer_id
	ORDER BY revenue_per_customer DESC
	LIMIT 10)
AS top_customer
;

-- Mission 17: Revenue by City

SELECT customers.city,
	SUM(unit_price * quantity) AS revenue_by_city 
FROM customers
JOIN orders
ON customers.customer_id = orders.customer_id
JOIN order_items
ON orders.order_id = order_items.order_id
GROUP BY customers.city
ORDER BY revenue_by_city DESC
;

-- Mission 18: Customer Segmentation

SELECT price_category,
	COUNT(*) AS number_of_customers
FROM(
	SELECT customers.customer_id,
		CASE 
			WHEN SUM(unit_price * quantity) >= 5000 THEN 'High-value'
			WHEN SUM(unit_price * quantity) >= 2000 AND SUM(unit_price * quantity)< 5000 THEN 'Medium-value'
			ELSE 'Low-value'
		END AS price_category
	FROM customers
	JOIN orders
	ON customers.customer_id = orders.customer_id
	JOIN order_items
	ON orders.order_id = order_items.order_id
	GROUP BY customers.customer_name , customers.customer_id
	)
AS customer_segments 
GROUP BY price_category;

-- Mission 19: Monthly Revenue Growth

SELECT month,monthly_revenue,previous_revenue,
	ROUND(
		(monthly_revenue-previous_revenue)
		/ previous_revenue * 100 , 2)
		AS monthly_growth_pct
FROM(
	SELECT month,
		monthly_revenue,
		SUM(monthly_revenue) OVER (ORDER BY month)
			AS previous_revenue
	FROM(
		SELECT DATE_TRUNC('month',order_date) AS month,
			SUM(unit_price * quantity) AS monthly_revenue
		FROM order_items
		JOIN orders
		ON order_items.order_id = orders.order_id
		GROUP BY month
	) AS monthly_sales
)AS revenue_growth
ORDER BY month;

-- Mission 20: Cumulative Revenue

SELECT month,
	monthly_revenue,
	SUM(monthly_revenue) OVER (ORDER BY month)
		AS cumulative_revenue
FROM(
	SELECT DATE_TRUNC('month',order_date) AS month,
	SUM(unit_price * quantity) AS monthly_revenue
FROM order_items
JOIN orders
ON order_items.order_id = orders.order_id 
GROUP BY month)
AS monthly_sales
ORDER BY month;

-- DATA QUALITY & CLEANING

-- Check 1: Missing Values

SELECT * FROM customers
WHERE customer_name IS NULL
	OR city IS NULL;

-- Check 2: Duplicate Records

SELECT customer_id ,
	COUNT(*) AS occurrences
FROM customers
GROUP BY customer_id
HAVING COUNT(*) >1
;

-- Check 3: Invalid Numerical Values

SELECT * FROM order_items
WHERE quantity <= 0 OR unit_price <=0 ;

-- Check 4: Inconsistent Text Values

SELECT city,INITCAP(TRIM(city)) AS clean_city
FROM customers
WHERE city<> INITCAP(TRIM(city))
;

