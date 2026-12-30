-- 03_by_channel.sql
-- Question: Did cancellation rates change by customer sign-up channel between periods?
-- Must do: Include available channels and retain unregistered orders separately.
-- Do not rank the unregistered group.
-- Run: sqlite3 ops.db < sql/03_by_channel.sql

-- A. Channel-wise orders and cancellations
WITH channel_data AS (
    SELECT
        CASE
            WHEN o.order_date BETWEEN '2026-08-01' AND '2026-09-30' THEN 'Period 1'
            WHEN o.order_date BETWEEN '2026-10-01' AND '2026-11-30' THEN 'Period 2'
        END AS period,
        CASE
            WHEN o.customer_id IS NULL THEN 'Unregistered'
            ELSE COALESCE(c.sign_up_channel, 'Unknown')
        END AS channel,
        COUNT(*) AS orders,
        SUM(o.status = 'cancelled') AS cancelled
    FROM orders o
    LEFT JOIN customers c ON o.customer_id = c.customer_id
    WHERE o.order_date BETWEEN '2026-08-01' AND '2026-11-30'
    GROUP BY period, channel
)
SELECT
    period, channel, orders, cancelled,
    ROUND(100.0 * cancelled / orders, 1) AS rate_pct,
    CASE
        WHEN channel = 'Unregistered' THEN 'Not ranked'
        WHEN orders >= 20 THEN 'Reliable'
        ELSE 'Below 20 - Do not rank'
    END AS reliability
FROM channel_data
ORDER BY period, channel;

-- B. Reconciliation: channel totals against period totals

WITH channel_data AS (
    SELECT
        CASE
            WHEN o.order_date BETWEEN '2026-08-01' AND '2026-09-30'
                THEN 'Period 1'
            ELSE 'Period 2'
        END AS period,
        CASE
            WHEN o.customer_id IS NULL THEN 'Unregistered'
            ELSE COALESCE(c.sign_up_channel, 'Unknown')
        END AS channel,
        COUNT(*) AS orders,
        SUM(o.status = 'cancelled') AS cancelled
    FROM orders o
    LEFT JOIN customers c
        ON o.customer_id = c.customer_id
    WHERE o.order_date BETWEEN '2026-08-01' AND '2026-11-30'
    GROUP BY period, channel
),
channel_totals AS (
    SELECT
        period,
        SUM(orders) AS channel_orders,
        SUM(cancelled) AS channel_cancelled
    FROM channel_data
    GROUP BY period
),
period_totals AS (
    SELECT
        CASE
            WHEN order_date BETWEEN '2026-08-01' AND '2026-09-30'
                THEN 'Period 1'
            ELSE 'Period 2'
        END AS period,
        COUNT(*) AS total_orders,
        SUM(status = 'cancelled') AS total_cancelled
    FROM orders
    WHERE order_date BETWEEN '2026-08-01' AND '2026-11-30'
    GROUP BY period
)
SELECT
    p.period,
    p.total_orders,
    COALESCE(c.channel_orders, 0) AS channel_orders,
    COALESCE(c.channel_orders, 0) - p.total_orders AS orders_difference,
    p.total_cancelled,
    COALESCE(c.channel_cancelled, 0) AS channel_cancelled,
    COALESCE(c.channel_cancelled, 0) - p.total_cancelled AS cancelled_difference
FROM period_totals p
LEFT JOIN channel_totals c ON p.period = c.period
ORDER BY p.period;
