-- 06_never_ordered.sql
-- Question: How many registered customers have never placed an order?
-- Must do: Show NOT IN, explain its NULL issue, then use NOT EXISTS and list the matching IDs.
-- Run: sqlite3 ops.db < sql/06_never_ordered.sql

-- A. Original unfiltered NOT IN result: 0.
-- The subquery contains 54 NULL customer IDs. For a nonmatching ID,
-- NOT IN evaluates to UNKNOWN rather than TRUE when a NULL is present.
SELECT COUNT(*) AS not_in
FROM customers
WHERE customer_id NOT IN (SELECT customer_id FROM orders);

-- B. Check NULL customer IDs in the orders table.
SELECT COUNT(*) AS null_customer_ids
FROM orders
WHERE customer_id IS NULL;

-- C. Correct result: 47 registered customers, using NULL-safe NOT EXISTS.
SELECT COUNT(*) AS corrected
FROM customers c
WHERE NOT EXISTS (SELECT 1 FROM orders o WHERE o.customer_id = c.customer_id);

-- D. List the matching customer IDs (F30).
SELECT c.customer_id
FROM customers c
WHERE NOT EXISTS (SELECT 1 FROM orders o WHERE o.customer_id = c.customer_id)
ORDER BY c.customer_id;

