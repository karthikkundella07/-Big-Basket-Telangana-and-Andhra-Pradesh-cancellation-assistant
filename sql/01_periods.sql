-- 01_periods.sql
-- Question: How many orders and cancellations were there in each period, and what was the cancellation rate?
-- Must do: Reconcile to CLEANING.md; every control difference must be 0.
-- Run: sqlite3 ops.db < sql/01_periods.sql

-- A. Both periods (order_date sets the period)
WITH period_orders AS (
    SELECT CASE WHEN order_date BETWEEN '2026-08-01' AND '2026-09-30'
                THEN 1 ELSE 2 END AS period,
           order_value, status
    FROM orders
    WHERE order_date BETWEEN '2026-08-01' AND '2026-11-30'
)
SELECT period, COUNT(*) AS orders,
       SUM(CASE WHEN status = 'delivered' THEN 1 ELSE 0 END) AS delivered,
       SUM(CASE WHEN status = 'cancelled' THEN 1 ELSE 0 END) AS cancelled,
       ROUND(100.0 * SUM(CASE WHEN status = 'cancelled' THEN 1 ELSE 0 END) / COUNT(*), 1) AS rate_pct,
       SUM(CASE WHEN status = 'cancelled' THEN order_value ELSE 0 END) AS value_lost_inr,
       SUM(CASE WHEN status = 'delivered' THEN order_value ELSE 0 END) AS delivered_revenue_inr
FROM period_orders
GROUP BY period
ORDER BY period;

-- B. Change in percentage points: Period 2 minus Period 1, using rounded rates.
WITH rates AS (
    SELECT CASE WHEN order_date < '2026-10-01' THEN 1 ELSE 2 END AS period,
           ROUND(100.0 * SUM(CASE WHEN status = 'cancelled' THEN 1 ELSE 0 END) / COUNT(*), 1) AS rate_pct
    FROM orders
    WHERE order_date BETWEEN '2026-08-01' AND '2026-11-30'
    GROUP BY period
)
SELECT ROUND(MAX(CASE WHEN period = 2 THEN rate_pct END) -
             MAX(CASE WHEN period = 1 THEN rate_pct END), 1) AS change_percentage_points
FROM rates;

-- C. Reconciliation to CLEANING.md (control totals): every difference must be 0.
SELECT COUNT(*) - 1587 AS orders_diff,
       SUM(CASE WHEN status = 'delivered' THEN 1 ELSE 0 END) - 1425 AS delivered_diff,
       SUM(CASE WHEN status = 'cancelled' THEN 1 ELSE 0 END) - 162 AS cancelled_diff,
       ROUND(ROUND(100.0 * SUM(status = 'cancelled') / COUNT(*), 1) - 10.2, 1) AS rate_diff,
       SUM(CASE WHEN status = 'delivered' THEN order_value ELSE 0 END) - 1249809 AS delivered_revenue_diff,
       SUM(CASE WHEN status = 'cancelled' THEN order_value ELSE 0 END) - 133486 AS cancelled_value_diff
FROM orders
WHERE order_date BETWEEN '2026-08-01' AND '2026-11-30';
