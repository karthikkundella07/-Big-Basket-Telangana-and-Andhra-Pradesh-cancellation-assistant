-- 01_periods.sql
-- Question: How many orders and cancellations were there in each period,
-- and what was the cancellation rate?
-- Must do: Reconcile to CLEANING.md; every control difference must be 0.
-- Run: sqlite3 ops.db < sql/01_periods.sql

-- A. Both periods (order_date sets the period)
SELECT
    CASE
        WHEN order_date BETWEEN '2026-08-01' AND '2026-09-30' THEN 'Period 1'
        WHEN order_date BETWEEN '2026-10-01' AND '2026-11-30' THEN 'Period 2'
    END AS period,
    COUNT(*) AS orders,
    SUM(status = 'cancelled') AS cancelled,
    ROUND(100.0 * SUM(status = 'cancelled') / COUNT(*), 1) AS rate_pct,
    SUM(CASE WHEN status = 'cancelled' THEN order_value ELSE 0 END) AS value_lost_inr,
    SUM(CASE WHEN status = 'delivered' THEN order_value ELSE 0 END) AS delivered_revenue_inr
FROM orders
WHERE order_date BETWEEN '2026-08-01' AND '2026-11-30'
GROUP BY period
ORDER BY period;

-- B. Change in points: Period 2 rate minus Period 1 rate, using rounded rates
WITH r AS (
    SELECT
        CASE
            WHEN order_date BETWEEN '2026-08-01' AND '2026-09-30' THEN 1
            WHEN order_date BETWEEN '2026-10-01' AND '2026-11-30' THEN 2
        END AS p,
        ROUND(100.0 * SUM(status = 'cancelled') / COUNT(*), 1) AS rate_pct
    FROM orders
    WHERE order_date BETWEEN '2026-08-01' AND '2026-11-30'
    GROUP BY p
)
SELECT
    (SELECT rate_pct FROM r WHERE p = 1) AS period1_rate_pct,
    (SELECT rate_pct FROM r WHERE p = 2) AS period2_rate_pct,
    ROUND(
        (SELECT rate_pct FROM r WHERE p = 2) -
        (SELECT rate_pct FROM r WHERE p = 1), 1
    ) AS change_points;

-- C. Reconciliation to CLEANING.md (control totals); every difference must be 0
SELECT 'orders' AS measure, 1587 AS cleaning_md, COUNT(*) AS from_sql,
       COUNT(*) - 1587 AS difference
FROM orders
UNION ALL
SELECT 'delivered', 1425, SUM(status = 'delivered'),
       SUM(status = 'delivered') - 1425
FROM orders
UNION ALL
SELECT 'cancelled', 162, SUM(status = 'cancelled'),
       SUM(status = 'cancelled') - 162
FROM orders
UNION ALL
SELECT 'delivered_revenue_inr', 1249809,
       SUM(CASE WHEN status = 'delivered' THEN order_value END),
       SUM(CASE WHEN status = 'delivered' THEN order_value END) - 1249809
FROM orders;
