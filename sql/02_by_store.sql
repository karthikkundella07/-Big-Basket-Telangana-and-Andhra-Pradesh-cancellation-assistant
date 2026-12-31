-- 02_by_store.sql
-- Question: Which stores had the highest cancellation rates in each period?
-- Must do: Include all nine stores in both periods; rank only groups with at least 20 orders.
-- Run: sqlite3 ops.db < sql/02_by_store.sql

-- A. Store-period counts, cancellation rates and reliable-store rankings.
WITH periods(period, start_date, end_date) AS (
    VALUES (1, '2026-08-01', '2026-09-30'), (2, '2026-10-01', '2026-11-30')
),
store_counts AS (
    SELECT p.period, s.store_code, s.store_name, s.city, s.store_type,
           COUNT(o.order_id) AS orders,
           SUM(CASE WHEN o.status = 'cancelled' THEN 1 ELSE 0 END) AS cancelled
    FROM stores s
    CROSS JOIN periods p
    LEFT JOIN orders o ON o.store_code = s.store_code
                      AND o.order_date BETWEEN p.start_date AND p.end_date
    GROUP BY p.period, s.store_code, s.store_name, s.city, s.store_type
),
rates AS (
    SELECT *, ROUND(100.0 * cancelled / NULLIF(orders, 0), 1) AS rate_pct
    FROM store_counts
),
reliable_ranks AS (
    SELECT period, store_code,
           RANK() OVER (PARTITION BY period ORDER BY rate_pct DESC) AS rate_rank
    FROM rates
    WHERE orders >= 20
)
SELECT r.period, r.store_code, r.store_name, r.city, r.store_type,
       r.orders, r.cancelled, r.rate_pct,
       CASE WHEN r.orders >= 20 THEN 'Reliable' ELSE 'Below 20' END AS reliability,
       k.rate_rank
FROM rates r
LEFT JOIN reliable_ranks k ON k.period = r.period AND k.store_code = r.store_code
ORDER BY r.period, CASE WHEN k.rate_rank IS NULL THEN 1 ELSE 0 END,
         k.rate_rank, r.store_code;
