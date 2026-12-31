-- 08_extra_facts.sql
-- Question: Which additional facts clarify the cancellation increase and its limitations?
-- Must do: Use the fixed periods; reproduce F10, F21–F27 and F47 from the database.
-- Run: sqlite3 ops.db < sql/08_extra_facts.sql

-- A. Mean website orders per reliable Dark Store; eligibility is based on
-- ALL orders per store-period, not only website orders. Zero counts are retained.
WITH periods(period, start_date, end_date) AS (
    VALUES (1, '2026-08-01', '2026-09-30'), (2, '2026-10-01', '2026-11-30')
),
store_counts AS (
    SELECT p.period, s.store_code, COUNT(o.order_id) AS orders,
           SUM(CASE WHEN c.sign_up_channel = 'website' THEN 1 ELSE 0 END) AS website_orders
    FROM stores s CROSS JOIN periods p
    LEFT JOIN orders o ON o.store_code = s.store_code
                      AND o.order_date BETWEEN p.start_date AND p.end_date
    LEFT JOIN customers c ON c.customer_id = o.customer_id
    WHERE s.store_type = 'Dark Store'
    GROUP BY p.period, s.store_code
)
SELECT period, COUNT(*) AS reliable_dark_stores,
       ROUND(AVG(website_orders), 2) AS mean_website_orders
FROM store_counts
WHERE orders >= 20
GROUP BY period ORDER BY period;

-- B. Vijayawada Central website sign-ups versus all other orders.
SELECT CASE WHEN o.order_date < '2026-10-01' THEN 1 ELSE 2 END AS period,
       CASE WHEN c.sign_up_channel = 'website' THEN 'website' ELSE 'other' END AS order_group,
       COUNT(*) AS orders, SUM(o.status = 'cancelled') AS cancelled,
       ROUND(100.0 * SUM(o.status = 'cancelled') / COUNT(*), 1) AS rate_pct
FROM orders o
LEFT JOIN customers c ON c.customer_id = o.customer_id
WHERE o.store_code = '051' AND o.order_date BETWEEN '2026-08-01' AND '2026-11-30'
GROUP BY period, order_group ORDER BY period, order_group DESC;

-- C. Orders outside Dark Store website in Period 2. COALESCE is essential:
-- an unregistered Dark Store buyer must be retained, not filtered out by NULL.
SELECT COUNT(*) AS orders, SUM(o.status = 'cancelled') AS cancelled,
       ROUND(100.0 * SUM(o.status = 'cancelled') / COUNT(*), 1) AS rate_pct,
       SUM(CASE WHEN o.status = 'cancelled' THEN o.order_value ELSE 0 END) AS cancelled_order_value_inr
FROM orders o JOIN stores s ON s.store_code = o.store_code
LEFT JOIN customers c ON c.customer_id = o.customer_id
WHERE o.order_date BETWEEN '2026-10-01' AND '2026-11-30'
  AND NOT (s.store_type = 'Dark Store' AND COALESCE(c.sign_up_channel, '') = 'website');

-- D. Period 2 Dark Store website cancelled order value and its share.
WITH lost AS (
    SELECT SUM(o.order_value) AS total_lost,
           SUM(CASE WHEN s.store_type = 'Dark Store' AND c.sign_up_channel = 'website'
                    THEN o.order_value ELSE 0 END) AS dark_website_lost,
           SUM(CASE WHEN s.store_type = 'Dark Store' AND c.sign_up_channel = 'website'
                    THEN 1 ELSE 0 END) AS dark_website_cancelled
    FROM orders o JOIN stores s ON s.store_code = o.store_code
    LEFT JOIN customers c ON c.customer_id = o.customer_id
    WHERE o.order_date BETWEEN '2026-10-01' AND '2026-11-30' AND o.status = 'cancelled'
)
SELECT dark_website_cancelled, dark_website_lost AS cancelled_order_value_inr,
       total_lost AS period2_cancelled_value_inr,
       ROUND(100.0 * dark_website_lost / NULLIF(total_lost, 0), 1) AS share_pct
FROM lost;

-- E. Opening dates, counts and rates of stores below the line, by period.
WITH periods(period, start_date, end_date) AS (
    VALUES (1, '2026-08-01', '2026-09-30'), (2, '2026-10-01', '2026-11-30')
),
counts AS (
    SELECT p.period, s.store_code, s.store_name, s.date_opened,
           COUNT(o.order_id) AS orders,
           SUM(CASE WHEN o.status = 'cancelled' THEN 1 ELSE 0 END) AS cancelled
    FROM stores s CROSS JOIN periods p
    LEFT JOIN orders o ON o.store_code = s.store_code
                      AND o.order_date BETWEEN p.start_date AND p.end_date
    GROUP BY p.period, s.store_code, s.store_name, s.date_opened
)
SELECT period, store_code, store_name, date_opened, orders, cancelled,
       ROUND(100.0 * cancelled / NULLIF(orders, 0), 1) AS rate_pct
FROM counts WHERE orders < 20
ORDER BY period, store_code;

-- F. Mean rating per period on rated delivered orders only.
SELECT CASE WHEN order_date < '2026-10-01' THEN 1 ELSE 2 END AS period,
       COUNT(rating) AS rated_delivered_orders, ROUND(AVG(rating), 2) AS mean_rating
FROM orders
WHERE order_date BETWEEN '2026-08-01' AND '2026-11-30'
  AND status = 'delivered' AND rating BETWEEN 1 AND 5
GROUP BY period ORDER BY period;

-- G. Cancelled orders with any nonblank delivery date.
SELECT COUNT(*) AS cancelled_with_delivery_date
FROM orders
WHERE status = 'cancelled' AND delivery_date IS NOT NULL AND TRIM(delivery_date) <> '';

-- H. Roster scope versus stores/cities with orders.
SELECT (SELECT COUNT(*) FROM stores) AS listed_stores,
       (SELECT COUNT(DISTINCT city) FROM stores) AS listed_cities,
       COUNT(DISTINCT store_code) AS active_stores, COUNT(DISTINCT city) AS active_cities,
       MIN(order_date) AS first_order_date, MAX(order_date) AS last_order_date
FROM orders
WHERE order_date BETWEEN '2026-08-01' AND '2026-11-30';

      
