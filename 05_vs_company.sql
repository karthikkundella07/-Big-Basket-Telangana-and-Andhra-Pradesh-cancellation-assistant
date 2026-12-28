-- 05_vs_company.sql
-- Question: Which reliable Period 2 stores are above the company-wide
-- cancellation rate?
-- Must do: Use a CTE; company rate uses all Period 2 orders.
-- Only stores with at least 20 orders are compared.
-- Run: sqlite3 ops.db < sql/05_vs_company.sql

-- A. Compare reliable stores against company cancellation rate
WITH company_rate AS (
    SELECT
        ROUND(100.0 * SUM(status = 'cancelled') / COUNT(*), 1) AS company_rate_pct
    FROM orders
    WHERE order_date BETWEEN '2026-10-01' AND '2026-11-30'
),
store_rates AS (
    SELECT
        s.store_code, s.store_name, s.city,
        COUNT(o.order_id) AS orders,
        SUM(o.status = 'cancelled') AS cancelled,
        ROUND(100.0 * SUM(o.status = 'cancelled') / COUNT(o.order_id), 1)
            AS store_rate_pct
    FROM stores s
    JOIN orders o ON s.store_code = o.store_code
    WHERE o.order_date BETWEEN '2026-10-01' AND '2026-11-30'
    GROUP BY s.store_code, s.store_name, s.city
    HAVING COUNT(o.order_id) >= 20
)
SELECT
    sr.store_code, sr.store_name, sr.city, sr.orders, sr.cancelled,
    sr.store_rate_pct, cr.company_rate_pct,
    ROUND(sr.store_rate_pct - cr.company_rate_pct, 1) AS difference_points
FROM store_rates sr
CROSS JOIN company_rate cr
WHERE sr.store_rate_pct > cr.company_rate_pct
ORDER BY difference_points DESC;

-- B. Company-wide Period 2 rate
SELECT
    COUNT(*) AS company_orders,
    SUM(status = 'cancelled') AS company_cancelled,
    ROUND(100.0 * SUM(status = 'cancelled') / COUNT(*), 1) AS company_rate_pct
FROM orders
WHERE order_date BETWEEN '2026-10-01' AND '2026-11-30';
