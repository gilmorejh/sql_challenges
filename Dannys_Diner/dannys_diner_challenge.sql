-- Table checks
SELECT *
FROM dannys_diner.members

SELECT *
FROM dannys_diner.menu

SELECT *
FROM dannys_diner.sales

SELECT *
FROM dannys_diner.sales as s
	JOIN dannys_diner.menu as m
	ON s.product_id = m.product_id
	LEFT JOIN dannys_diner.members as b
	ON s.customer_id = b.customer_id

-- Total each customer spent
SELECT s.customer_id , SUM(m.price) as total_spent
FROM dannys_diner.menu as m
	JOIN dannys_diner.sales as s
	ON m.product_id = s.product_id
GROUP BY s.customer_id

-- Number of days customers visited the resturaunt
SELECT s.customer_id, COUNT(s.order_date) as days_visited
FROM dannys_diner.sales as s
GROUP BY s.customer_id

-- First item purchased by each customer
WITH first_orders AS (
	SELECT s.customer_id, MIN(s.order_date) as first_order
	FROM dannys_diner.sales as s
	GROUP BY s.customer_id
)

SELECT s.customer_id, first_orders.first_order, m.product_name
FROM first_orders
JOIN dannys_diner.sales as s
	ON first_orders.customer_id = s.customer_id
	AND first_orders.first_order = s.order_date
JOIN dannys_diner.menu as m
	ON s.product_id = m.product_id

-- Items purchased before becoming a member
SELECT s.customer_id, m.product_name, s.order_date, b.join_date
FROM dannys_diner.sales as s
	JOIN dannys_diner.menu as m
	ON s.product_id = m.product_id
	JOIN dannys_diner.members as b
	ON s.customer_id = b.customer_id
WHERE s.order_date < b.join_date

-- Total spend before becoming a member
SELECT s.customer_id, SUM(m.price) AS total_spent
FROM dannys_diner.sales as s
	JOIN dannys_diner.menu as m
	ON s.product_id = m.product_id
	LEFT JOIN dannys_diner.members as b
	ON s.customer_id = b.customer_id
WHERE s.order_date < b.join_date
	OR b.join_date IS NULL
GROUP BY s.customer_id
ORDER BY s.customer_id

-- Loyalty points calculations
SELECT s.customer_id, 
SUM(m.price) as total_spent, 
(SUM(CASE
		WHEN m.product_name = 'sushi' THEN m.price * 20
		ELSE m.price * 10 END)) AS total_points
FROM dannys_diner.sales as s
	JOIN dannys_diner.menu as m
	ON s.product_id =  m.product_id
	LEFT JOIN dannys_diner.members as b
	ON s.customer_id = b.customer_id
WHERE s.order_date > b.join_date
GROUP BY s.customer_id
ORDER BY s.customer_id

-- First week bonus loyaly points
SELECT s.customer_id, 
SUM(m.price) as total_spent, 
(SUM(CASE
		WHEN s.order_date BETWEEN b.join_date
			AND DATEADD(DAY, 6, b.join_date) THEN m.price * 20
		WHEN m.product_name = 'sushi' THEN m.price * 20
		ELSE m.price * 10 END)) AS total_points
FROM dannys_diner.sales as s
	JOIN dannys_diner.menu as m
	ON s.product_id =  m.product_id
	LEFT JOIN dannys_diner.members as b
	ON s.customer_id = b.customer_id
WHERE s.order_date >= b.join_date AND s.order_date < '2021-02-01'
GROUP BY s.customer_id
ORDER BY s.customer_id

-- Full Table
SELECT 
	s.customer_id, 
	s.order_date, 
	m.product_name, 
	m.price,
	CASE
		WHEN s.order_date < b.join_date THEN 'N'
		ELSE 'Y' END AS member
FROM dannys_diner.sales as s
	JOIN dannys_diner.menu as m
	ON s.product_id = m.product_id
	LEFT JOIN dannys_diner.members as b
	ON s.customer_id = b.customer_id