-- 05_vs_company.sql
-- Question: Which reliable stores are above the cluster cancellation rate in Period 2?
-- Must do: Use a CTE; benchmark all Period 2 orders and compare unrounded rates.
-- Run: sqlite3 ops.db < sql/05_vs_company.sql

-- A. Compare reliable stores to the Period 2 cluster benchmark.
-- Benchmark is the cluster rate over ALL Period 2 orders.
-- Compare unrounded rates; display rates at one decimal place.
WITH company AS (
    SELECT COUNT(*) AS cluster_orders, SUM(status = 'cancelled') AS cluster_cancelled,
           100.0 * SUM(status = 'cancelled') / COUNT(*) AS cluster_rate
    FROM orders
    WHERE order_date BETWEEN '2026-10-01' AND '2026-11-30'
),
store_rates AS (
    SELECT s.store_code, s.store_name, COUNT(o.order_id) AS orders,
           SUM(o.status = 'cancelled') AS cancelled,
           100.0 * SUM(o.status = 'cancelled') / COUNT(o.order_id) AS store_rate
    FROM stores s
    JOIN orders o ON o.store_code = s.store_code
    WHERE o.order_date BETWEEN '2026-10-01' AND '2026-11-30'
    GROUP BY s.store_code, s.store_name
    HAVING COUNT(o.order_id) >= 20
)
SELECT s.store_code, s.store_name, s.orders, s.cancelled,
       ROUND(s.store_rate, 1) AS rate_pct,
       c.cluster_orders, c.cluster_cancelled, ROUND(c.cluster_rate, 1) AS cluster_rate_pct
FROM store_rates s CROSS JOIN company c
WHERE s.store_rate > c.cluster_rate
ORDER BY rate_pct DESC, s.store_code;

    
