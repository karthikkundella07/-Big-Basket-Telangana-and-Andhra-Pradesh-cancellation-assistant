-- 03_by_channel.sql
-- Question: How did cancellation rates change by customer sign-up channel?
-- Must do: Retain unregistered orders separately; never rank them as a sign-up channel.
-- Run: sqlite3 ops.db < sql/03_by_channel.sql

-- A. Channel-period counts, cancellation rates and reliable-channel rankings.
-- Channel means customer sign-up channel, not actual ordering interface.
-- LEFT JOIN retains unregistered orders; they are never ranked.
WITH channel_counts AS (
    SELECT CASE WHEN o.order_date < '2026-10-01' THEN 1 ELSE 2 END AS period,
           COALESCE(c.sign_up_channel, 'Unregistered') AS sign_up_channel,
           COUNT(*) AS orders, SUM(o.status = 'cancelled') AS cancelled
    FROM orders o
    LEFT JOIN customers c ON c.customer_id = o.customer_id
    WHERE o.order_date BETWEEN '2026-08-01' AND '2026-11-30'
    GROUP BY period, COALESCE(c.sign_up_channel, 'Unregistered')
),
rates AS (
    SELECT *, ROUND(100.0 * cancelled / NULLIF(orders, 0), 1) AS rate_pct
    FROM channel_counts
),
ranked AS (
    SELECT period, sign_up_channel,
           RANK() OVER (PARTITION BY period ORDER BY rate_pct DESC) AS rate_rank
    FROM rates
    WHERE orders >= 20 AND sign_up_channel <> 'Unregistered'
)
SELECT r.period, r.sign_up_channel, r.orders, r.cancelled, r.rate_pct,
       CASE WHEN r.sign_up_channel = 'Unregistered' THEN 'Non-channel; not ranked'
            WHEN r.orders < 20 THEN 'Below 20; not ranked'
            ELSE 'Reliable' END AS reliability,
       k.rate_rank
FROM rates r
LEFT JOIN ranked k ON k.period = r.period AND k.sign_up_channel = r.sign_up_channel
ORDER BY r.period, CASE WHEN k.rate_rank IS NULL THEN 1 ELSE 0 END,
         k.rate_rank, r.sign_up_channel;
