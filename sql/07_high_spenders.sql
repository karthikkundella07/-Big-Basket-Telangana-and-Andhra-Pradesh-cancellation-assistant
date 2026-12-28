-- 07_high_spenders.sql
-- Question: Which registered customers have delivered spending above
-- the average delivered spend per registered customer?
-- Must do: Use a table subquery; average is calculated per customer
-- with at least one delivered order.
-- Run: sqlite3 ops.db < sql/07_high_spenders.sql

-- A. Calculate average delivered spend per registered customer
SELECT ROUND(AVG(customer_spend), 2) AS average_delivered_spend
FROM (
    SELECT customer_id, SUM(order_value) AS customer_spend
    FROM orders
    WHERE status = 'delivered'
      AND customer_id IS NOT NULL
    GROUP BY customer_id
);

-- B. Identify customers spending above average (table subquery)
SELECT
    customer_id, customer_name, delivered_orders, total_delivered_spend
FROM (
    SELECT
        c.customer_id,
        c.customer_name,
        COUNT(o.order_id) AS delivered_orders,
        SUM(o.order_value) AS total_delivered_spend
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    WHERE o.status = 'delivered'
    GROUP BY c.customer_id, c.customer_name
) AS customer_spending
WHERE total_delivered_spend > (
    SELECT AVG(customer_spend)
    FROM (
        SELECT customer_id, SUM(order_value) AS customer_spend
        FROM orders
        WHERE status = 'delivered'
          AND customer_id IS NOT NULL
        GROUP BY customer_id
    ) AS average_spending
)
ORDER BY total_delivered_spend DESC;

-- C. Count customers above average
SELECT COUNT(*) AS customers_above_average
FROM (
    SELECT customer_id, SUM(order_value) AS customer_spend
    FROM orders
    WHERE status = 'delivered'
      AND customer_id IS NOT NULL
    GROUP BY customer_id
) AS customer_spending
WHERE customer_spend > (
    SELECT AVG(customer_spend)
    FROM (
        SELECT customer_id, SUM(order_value) AS customer_spend
        FROM orders
        WHERE status = 'delivered'
          AND customer_id IS NOT NULL
        GROUP BY customer_id
    ) AS average_spending
);
