-- 06_never_ordered.sql
-- Question: How many registered customers have never placed an order?
-- Must do: Show NOT IN, explain the NULL issue, then show corrected NOT EXISTS.
-- Run: sqlite3 ops.db < sql/06_never_ordered.sql

-- A. NOT IN method (can be affected by NULL in orders.customer_id)
SELECT COUNT(*) AS not_in_count
FROM customers
WHERE customer_id NOT IN (
    SELECT customer_id FROM orders
);

-- B. Check NULL customer IDs in orders
SELECT COUNT(*) AS unregistered_orders
FROM orders
WHERE customer_id IS NULL; 

-- NOT IN returns 0 because the subquery contains NULL customer IDs.
-- For unmatched customers, NOT IN evaluates to UNKNOWN.
-- NOT EXISTS avoids this NULL issue and returns the correct count of 47.

-- C. Correct method: NOT EXISTS
SELECT COUNT(*) AS corrected_count
FROM customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.customer_id = c.customer_id
);

-- D. Display customers who never ordered
SELECT
    c.customer_id, c.customer_name, c.sign_up_date, c.sign_up_channel
FROM customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.customer_id = c.customer_id
)
ORDER BY c.customer_id;

-- E. Compare both counts
SELECT
    (SELECT COUNT(*)
     FROM customers
     WHERE customer_id NOT IN (SELECT customer_id FROM orders)) AS not_in_count,
    (SELECT COUNT(*)
     FROM customers c
     WHERE NOT EXISTS (
         SELECT 1 FROM orders o WHERE o.customer_id = c.customer_id
     )) AS corrected_count;
