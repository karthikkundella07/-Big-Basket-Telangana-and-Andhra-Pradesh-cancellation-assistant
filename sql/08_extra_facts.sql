-- 08_extra_facts.sql
-- Question: What additional facts help explain the cancellation increase
-- and test the competing hypotheses?
-- Must do: Calculate additional facts for FACTS.md using the two fixed periods.
-- Run: sqlite3 ops.db < sql/08_extra_facts.sql

-- A. Average website orders per reliable Dark Store (at least 20 orders)
WITH periods AS (
    SELECT 'Period 1' AS period, '2026-08-01' AS start_date, '2026-09-30' AS end_date
    UNION ALL
    SELECT 'Period 2', '2026-10-01', '2026-11-30'
),
dark_counts AS (
    SELECT
        p.period, s.store_code, s.store_name,
        COUNT(o.order_id) AS orders,
        SUM(CASE WHEN c.sign_up_channel = 'website' THEN 1 ELSE 0 END)
            AS website_orders
    FROM stores s
    CROSS JOIN periods p
    LEFT JOIN orders o
        ON s.store_code = o.store_code
       AND o.order_date BETWEEN p.start_date AND p.end_date
    LEFT JOIN customers c ON o.customer_id = c.customer_id
    WHERE s.store_type = 'Dark Store'
    GROUP BY p.period, s.store_code, s.store_name
)
SELECT
    period,
    COUNT(*) AS reliable_dark_stores,
    ROUND(AVG(website_orders), 2) AS mean_website_orders
FROM dark_counts
WHERE orders >= 20
GROUP BY period
ORDER BY period;

-- B. Vijayawada Central: website against other orders, by period
SELECT
    CASE
        WHEN o.order_date BETWEEN '2026-08-01' AND '2026-09-30' THEN 'Period 1'
        ELSE 'Period 2'
    END AS period,
    CASE
        WHEN c.sign_up_channel = 'website' THEN 'Website'
        ELSE 'Other orders'
    END AS order_group,
    COUNT(*) AS orders,
    SUM(o.status = 'cancelled') AS cancelled,
    ROUND(100.0 * SUM(o.status = 'cancelled') / COUNT(*), 1) AS rate_pct
FROM orders o
JOIN stores s ON o.store_code = s.store_code
LEFT JOIN customers c ON o.customer_id = c.customer_id
WHERE s.store_name = 'Vijayawada Central'
  AND o.order_date BETWEEN '2026-08-01' AND '2026-11-30'
GROUP BY period, order_group
ORDER BY period, order_group;

-- C. Period 2 orders outside Dark Store website
SELECT COUNT(*) AS orders_outside_dark_store_website
FROM orders o
JOIN stores s ON o.store_code = s.store_code
LEFT JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_date BETWEEN '2026-10-01' AND '2026-11-30'
  AND NOT (
      s.store_type = 'Dark Store'
      AND COALESCE(c.sign_up_channel, '') = 'website'
  );

-- D. Period 2 cancelled value in Dark Store website orders
SELECT
    COUNT(*) AS cancelled_orders,
    SUM(o.order_value) AS value_lost_inr
FROM orders o
JOIN stores s ON o.store_code = s.store_code
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_date BETWEEN '2026-10-01' AND '2026-11-30'
  AND s.store_type = 'Dark Store'
  AND c.sign_up_channel = 'website'
  AND o.status = 'cancelled';

-- E. Stores below the reliability threshold in Period 2
SELECT
    s.store_code, s.store_name, s.city, s.date_opened,
    COUNT(o.order_id) AS period2_orders
FROM stores s
LEFT JOIN orders o
    ON s.store_code = o.store_code
   AND o.order_date BETWEEN '2026-10-01' AND '2026-11-30'
GROUP BY s.store_code, s.store_name, s.city, s.date_opened
HAVING COUNT(o.order_id) < 20
ORDER BY period2_orders, s.store_name;

-- F. Mean ratings per period (valid rated delivered orders only)
SELECT
    CASE
        WHEN order_date BETWEEN '2026-08-01' AND '2026-09-30' THEN 'Period 1'
        ELSE 'Period 2'
    END AS period,
    COUNT(rating) AS rated_delivered_orders,
    ROUND(AVG(rating), 2) AS mean_rating
FROM orders
WHERE status = 'delivered'
  AND rating BETWEEN 1 AND 5
  AND order_date BETWEEN '2026-08-01' AND '2026-11-30'
GROUP BY period
ORDER BY period;

-- G. Cancelled orders with a delivery date
SELECT COUNT(*) AS cancelled_with_delivery_date
FROM orders
WHERE status = 'cancelled'
  AND delivery_date IS NOT NULL
  AND TRIM(delivery_date) <> '';

-- H. Analysis scope
SELECT
    'BigBasket Telangana and Andhra Pradesh' AS project,
    'Synthetic dataset' AS data_source,
    '2026-08-01 to 2026-11-30' AS analysis_period,
    COUNT(*) AS total_orders,
    (SELECT COUNT(DISTINCT store_code) FROM stores) AS listed_stores,
    (SELECT COUNT(DISTINCT city) FROM stores) AS listed_cities,
    COUNT(DISTINCT store_code) AS stores_with_orders,
    COUNT(DISTINCT city) AS cities_with_orders
FROM orders
WHERE order_date BETWEEN '2026-08-01' AND '2026-11-30';
