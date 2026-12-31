-- 07_high_spenders.sql
-- Question: Which registered customers spent above the average delivered spend?
-- Must do: Use a table subquery; compare with the unrounded per-customer average.
-- Run: sqlite3 ops.db < sql/07_high_spenders.sql

-- A. Average delivered spend and count of customers above average.
-- Delivered spend is calculated per registered customer who has delivered orders.
-- A table subquery computes the average of those per-customer totals.
-- Compare with the UNROUNDED average; round only the displayed average.
WITH spending AS (
    SELECT o.customer_id, COUNT(*) AS delivered_orders, SUM(o.order_value) AS delivered_spend
    FROM orders o
    JOIN customers c ON c.customer_id = o.customer_id
    WHERE o.status = 'delivered'
    GROUP BY o.customer_id
),
benchmark AS (
    SELECT AVG(delivered_spend) AS average_inr
    FROM (SELECT delivered_spend FROM spending) AS customer_totals
)
SELECT COUNT(*) AS customers_with_delivered_orders,
       ROUND(b.average_inr, 2) AS average_inr,
       SUM(CASE WHEN s.delivered_spend > b.average_inr THEN 1 ELSE 0 END) AS customers_above
FROM spending s CROSS JOIN benchmark b
GROUP BY b.average_inr;

-- B. Customer result list, matching F33.
WITH spending AS (
    SELECT o.customer_id, COUNT(*) AS delivered_orders, SUM(o.order_value) AS delivered_spend
    FROM orders o
    JOIN customers c ON c.customer_id = o.customer_id
    WHERE o.status = 'delivered'
    GROUP BY o.customer_id
)
SELECT customer_id, delivered_orders, delivered_spend AS delivered_spend_inr
FROM spending
WHERE delivered_spend > (
    SELECT AVG(delivered_spend) FROM (SELECT delivered_spend FROM spending) AS customer_totals
)
ORDER BY delivered_spend DESC, customer_id;

