-- 02_by_store.sql
-- Question: Which stores had the highest cancellation rates in each period?
-- Must do: Include all 9 stores, including stores with no orders.
-- Only stores with at least 20 orders are reliable; smaller groups are not ranked.
-- Run: sqlite3 ops.db < sql/02_by_store.sql

-- A. Store-wise orders and cancellations in both periods
WITH periods AS (
    SELECT 'Period 1' AS period, '2026-08-01' AS start_date, '2026-09-30' AS end_date
    UNION ALL
    SELECT 'Period 2', '2026-10-01', '2026-11-30'
),
store_period AS (
    SELECT
        s.store_code, s.store_name, s.city, s.store_type, p.period,
        COUNT(o.order_id) AS orders,
        SUM(CASE WHEN o.status = 'cancelled' THEN 1 ELSE 0 END) AS cancelled
    FROM stores s
    CROSS JOIN periods p
    LEFT JOIN orders o
        ON o.store_code = s.store_code
       AND o.order_date BETWEEN p.start_date AND p.end_date
    GROUP BY s.store_code, s.store_name, s.city, s.store_type, p.period
)
SELECT
    store_code, store_name, city, store_type, period, orders, cancelled,
    ROUND(100.0 * cancelled / NULLIF(orders, 0), 1) AS rate_pct,
    CASE WHEN orders >= 20 THEN 'Reliable'
         ELSE 'Below 20 - Do not rank' END AS reliability
FROM store_period
ORDER BY period, orders DESC;

-- B. Reliable stores only (at least 20 orders)
WITH periods AS (
    SELECT 'Period 1' AS period, '2026-08-01' AS start_date, '2026-09-30' AS end_date
    UNION ALL
    SELECT 'Period 2', '2026-10-01', '2026-11-30'
),
store_counts AS (
    SELECT
        s.store_code, s.store_name, p.period,
        COUNT(o.order_id) AS orders,
        SUM(CASE WHEN o.status = 'cancelled' THEN 1 ELSE 0 END) AS cancelled
    FROM stores s
    CROSS JOIN periods p
    LEFT JOIN orders o
        ON o.store_code = s.store_code
       AND o.order_date BETWEEN p.start_date AND p.end_date
    GROUP BY s.store_code, s.store_name, p.period
)
SELECT
    store_code, store_name, period, orders, cancelled,
    ROUND(100.0 * cancelled / orders, 1) AS rate_pct
FROM store_counts
WHERE orders >= 20
ORDER BY period, rate_pct DESC;

-- C. Stores below the reliability threshold, including zero-order stores
WITH periods AS (
    SELECT 'Period 1' AS period, '2026-08-01' AS start_date, '2026-09-30' AS end_date
    UNION ALL
    SELECT 'Period 2', '2026-10-01', '2026-11-30'
),
store_counts AS (
    SELECT
        s.store_code, s.store_name, p.period,
        COUNT(o.order_id) AS orders
    FROM stores s
    CROSS JOIN periods p
    LEFT JOIN orders o
        ON o.store_code = s.store_code
       AND o.order_date BETWEEN p.start_date AND p.end_date
    GROUP BY s.store_code, s.store_name, p.period
)
SELECT store_code, store_name, period, orders,
       'Below 20 - Do not rank' AS reliability
FROM store_counts
WHERE orders < 20
ORDER BY period, orders;
