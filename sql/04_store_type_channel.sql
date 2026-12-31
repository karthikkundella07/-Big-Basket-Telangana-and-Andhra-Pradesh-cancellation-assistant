-- Store type by sign-up channel and period, with unregistered orders retained.
WITH groups AS (
    SELECT CASE WHEN o.order_date < '2026-10-01' THEN 1 ELSE 2 END AS period,
           s.store_type, COALESCE(c.sign_up_channel, 'Unregistered') AS sign_up_channel,
           COUNT(*) AS orders, SUM(o.status = 'cancelled') AS cancelled
    FROM orders o
    JOIN stores s ON s.store_code = o.store_code
    LEFT JOIN customers c ON c.customer_id = o.customer_id
    WHERE o.order_date BETWEEN '2026-08-01' AND '2026-11-30'
    GROUP BY period, s.store_type, COALESCE(c.sign_up_channel, 'Unregistered')
)
SELECT period, store_type, sign_up_channel, orders, cancelled,
       ROUND(100.0 * cancelled / NULLIF(orders, 0), 1) AS rate_pct,
       CASE WHEN sign_up_channel = 'Unregistered' THEN 'Non-channel; not ranked'
            WHEN orders < 20 THEN 'Below 20; not ranked'
            ELSE 'Reliable' END AS reliability
FROM groups
ORDER BY period, store_type, CASE WHEN sign_up_channel = 'Unregistered' THEN 1 ELSE 0 END,
         sign_up_channel;
