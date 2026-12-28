-- 04_store_type_channel.sql
-- Question: Which store-type and customer-channel combinations had the highest
-- cancellation rates in each period?
-- Must do: Retain unregistered orders separately; show period and reliability.
-- Run: sqlite3 ops.db < sql/04_store_type_channel.sql

-- A. Store type, channel and period analysis
SELECT
    CASE
        WHEN o.order_date BETWEEN '2026-08-01' AND '2026-09-30' THEN 'Period 1'
        ELSE 'Period 2'
    END AS period,
    s.store_type,
    CASE
        WHEN o.customer_id IS NULL THEN 'Unregistered'
        ELSE COALESCE(c.sign_up_channel, 'Unknown')
    END AS channel,
    COUNT(*) AS orders,
    SUM(o.status = 'cancelled') AS cancelled,
    ROUND(100.0 * SUM(o.status = 'cancelled') / COUNT(*), 1) AS rate_pct,
    CASE WHEN COUNT(*) >= 20 THEN 'Reliable'
         ELSE 'Below 20 - Do not rank' END AS reliability
FROM orders o
JOIN stores s ON o.store_code = s.store_code
LEFT JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_date BETWEEN '2026-08-01' AND '2026-11-30'
GROUP BY period, s.store_type, channel
ORDER BY period, s.store_type, rate_pct DESC;

-- B. Reconciliation to total orders by period; every difference must be 0
WITH grouped AS (
    SELECT
        CASE
            WHEN o.order_date BETWEEN '2026-08-01' AND '2026-09-30' THEN 'Period 1'
            ELSE 'Period 2'
        END AS period,
        COUNT(*) AS grouped_orders
    FROM orders o
    JOIN stores s ON o.store_code = s.store_code
    LEFT JOIN customers c ON o.customer_id = c.customer_id
    WHERE o.order_date BETWEEN '2026-08-01' AND '2026-11-30'
    GROUP BY period, s.store_type,
             CASE WHEN o.customer_id IS NULL THEN 'Unregistered'
                  ELSE COALESCE(c.sign_up_channel, 'Unknown') END
),
grouped_totals AS (
    SELECT period, SUM(grouped_orders) AS grouped_orders
    FROM grouped
    GROUP BY period
),
period_totals AS (
    SELECT
        CASE
            WHEN order_date BETWEEN '2026-08-01' AND '2026-09-30' THEN 'Period 1'
            ELSE 'Period 2'
        END AS period,
        COUNT(*) AS total_orders
    FROM orders
    WHERE order_date BETWEEN '2026-08-01' AND '2026-11-30'
    GROUP BY period
)
SELECT
    p.period, p.total_orders, g.grouped_orders,
    g.grouped_orders - p.total_orders AS difference
FROM period_totals p
JOIN grouped_totals g ON p.period = g.period
ORDER BY p.period;
