# BigBasket Capstone SQL Queries

## sql/01_periods.sql

```sql
-- 01_periods.sql
-- Question: How many orders and cancellations were there in each period, and what was the rate?
-- Must do: reconcile to the cleaning control totals; every difference must be 0.
-- Run: sqlite3 ops.db < sql/01_periods.sql

-- A. Both periods (order_date sets the period)
SELECT CASE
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

-- B. Change in points: Period 2 minus Period 1, using the rounded rates
WITH r AS (
    SELECT CASE WHEN order_date <= '2026-09-30' THEN 1 ELSE 2 END AS p,
           ROUND(100.0 * SUM(status = 'cancelled') / COUNT(*), 1) AS rate_pct
    FROM orders
    WHERE order_date BETWEEN '2026-08-01' AND '2026-11-30'
    GROUP BY p
)
SELECT (SELECT rate_pct FROM r WHERE p = 1) AS period1_rate_pct,
       (SELECT rate_pct FROM r WHERE p = 2) AS period2_rate_pct,
       ROUND((SELECT rate_pct FROM r WHERE p = 2)
           - (SELECT rate_pct FROM r WHERE p = 1), 1) AS change_points;

-- C. Reconciliation to cleaning control totals: every difference must be 0
SELECT 'orders' AS measure, 1587 AS cleaning_md,
       COUNT(*) AS from_sql,
       COUNT(*) - 1587 AS difference
FROM orders
UNION ALL
SELECT 'delivered', 1425,
       SUM(status = 'delivered'),
       SUM(status = 'delivered') - 1425
FROM orders
UNION ALL
SELECT 'cancelled', 162,
       SUM(status = 'cancelled'),
       SUM(status = 'cancelled') - 162
FROM orders
UNION ALL
SELECT 'delivered_revenue_inr', 1249809,
       SUM(CASE WHEN status = 'delivered' THEN order_value ELSE 0 END),
       SUM(CASE WHEN status = 'delivered' THEN order_value ELSE 0 END) - 1249809
FROM orders;

-- D. Overall cancellation rate for the four-month dataset, not a full year
SELECT COUNT(*) AS orders,
       SUM(status = 'delivered') AS delivered,
       SUM(status = 'cancelled') AS cancelled,
       ROUND(100.0 * SUM(status = 'cancelled') / COUNT(*), 1) AS rate_pct
FROM orders
WHERE order_date BETWEEN '2026-08-01' AND '2026-11-30';
```

## sql/02_by_store.sql

```sql
-- 02_by_store.sql
-- Question: Which reliable stores had the highest cancellation rates in each period?
-- Must do: retain all stores, including those with zero orders; never rank groups below 20 orders.
-- Run: sqlite3 ops.db < sql/02_by_store.sql

-- A. Reliable stores (at least 20 orders in the period), highest rate first
WITH periods(period, date_from, date_to) AS (
    VALUES ('Period 1', '2026-08-01', '2026-09-30'),
           ('Period 2', '2026-10-01', '2026-11-30')
),
store_counts AS (
    SELECT p.period, s.store_code, s.store_name, s.city,
           COUNT(o.order_id) AS orders,
           SUM(CASE WHEN o.status = 'cancelled' THEN 1 ELSE 0 END) AS cancelled
    FROM stores s
    CROSS JOIN periods p
    LEFT JOIN orders o ON o.store_code = s.store_code
        AND o.order_date BETWEEN p.date_from AND p.date_to
    GROUP BY p.period, s.store_code, s.store_name, s.city
)
SELECT period, store_code, store_name, city, orders, cancelled,
       ROUND(100.0 * cancelled / NULLIF(orders, 0), 1) AS rate_pct
FROM store_counts
WHERE orders >= 20
ORDER BY period, rate_pct DESC, store_name;

-- B. Stores below the line (fewer than 20 orders), including zero-order stores
WITH periods(period, date_from, date_to) AS (
    VALUES ('Period 1', '2026-08-01', '2026-09-30'),
           ('Period 2', '2026-10-01', '2026-11-30')
),
store_counts AS (
    SELECT p.period, s.store_code, s.store_name, s.date_opened,
           COUNT(o.order_id) AS orders,
           SUM(CASE WHEN o.status = 'cancelled' THEN 1 ELSE 0 END) AS cancelled
    FROM stores s
    CROSS JOIN periods p
    LEFT JOIN orders o ON o.store_code = s.store_code
        AND o.order_date BETWEEN p.date_from AND p.date_to
    GROUP BY p.period, s.store_code, s.store_name, s.date_opened
)
SELECT period, store_code, store_name, date_opened, orders, cancelled,
       ROUND(100.0 * cancelled / NULLIF(orders, 0), 1) AS rate_pct,
       'Not ranked' AS ranking_status
FROM store_counts
WHERE orders < 20
ORDER BY period, store_code;
-- NULL rate_pct means the rate is undefined, not 0%.
```

## sql/03_by_channel.sql

```sql
-- 03_by_channel.sql
-- Question: Which sign-up channels had the highest cancellation rates in each period?
-- Must do: retain unregistered orders as a separate non-channel row, never ranked.
-- Run: sqlite3 ops.db < sql/03_by_channel.sql

-- A. Cancellation rates by sign-up channel and period
WITH channel_counts AS (
    SELECT CASE
               WHEN o.order_date BETWEEN '2026-08-01' AND '2026-09-30' THEN 'Period 1'
               WHEN o.order_date BETWEEN '2026-10-01' AND '2026-11-30' THEN 'Period 2'
           END AS period,
           COALESCE(c.sign_up_channel, 'Unregistered') AS channel,
           COUNT(*) AS orders,
           SUM(o.status = 'cancelled') AS cancelled
    FROM orders o
    LEFT JOIN customers c ON o.customer_id = c.customer_id
    WHERE o.order_date BETWEEN '2026-08-01' AND '2026-11-30'
    GROUP BY period, COALESCE(c.sign_up_channel, 'Unregistered')
)
SELECT period, channel, orders, cancelled,
       ROUND(100.0 * cancelled / NULLIF(orders, 0), 1) AS rate_pct,
       CASE WHEN channel = 'Unregistered' THEN 'Non-channel; not ranked'
            WHEN orders < 20 THEN 'Below the line; not ranked'
            ELSE 'Reliable' END AS ranking_status
FROM channel_counts
ORDER BY period,
         CASE WHEN channel = 'Unregistered' OR orders < 20 THEN 1 ELSE 0 END,
         CASE WHEN channel <> 'Unregistered' AND orders >= 20
              THEN ROUND(100.0 * cancelled / orders, 1) END DESC,
         channel;
-- Sign-up channel is not necessarily the interface used to place the order.
```

## sql/04_store_type_channel.sql

```sql
-- 04_store_type_channel.sql
-- Question: How did cancellation rates differ by store type and sign-up channel?
-- Must do: include unregistered orders and show both periods.
-- Run: sqlite3 ops.db < sql/04_store_type_channel.sql

-- A. Store type, sign-up channel and period
WITH type_channel_counts AS (
    SELECT CASE
               WHEN o.order_date BETWEEN '2026-08-01' AND '2026-09-30' THEN 'Period 1'
               WHEN o.order_date BETWEEN '2026-10-01' AND '2026-11-30' THEN 'Period 2'
           END AS period,
           s.store_type,
           COALESCE(c.sign_up_channel, 'Unregistered') AS channel,
           COUNT(*) AS orders,
           SUM(o.status = 'cancelled') AS cancelled
    FROM orders o
    JOIN stores s ON o.store_code = s.store_code
    LEFT JOIN customers c ON o.customer_id = c.customer_id
    WHERE o.order_date BETWEEN '2026-08-01' AND '2026-11-30'
    GROUP BY period, s.store_type, COALESCE(c.sign_up_channel, 'Unregistered')
)
SELECT period, store_type, channel, orders, cancelled,
       ROUND(100.0 * cancelled / NULLIF(orders, 0), 1) AS rate_pct,
       CASE WHEN channel = 'Unregistered' THEN 'Non-channel; not ranked'
            WHEN orders < 20 THEN 'Below the line; not ranked'
            ELSE 'Reliable' END AS ranking_status
FROM type_channel_counts
ORDER BY period, store_type,
         CASE WHEN channel = 'Unregistered' THEN 1 ELSE 0 END, channel;
```

## sql/05_vs_company.sql

```sql
-- 05_vs_company.sql
-- Question: Which reliable Period 2 stores exceeded the Period 2 cluster cancellation rate?
-- Must do: use a CTE and calculate the cluster rate over all Period 2 orders.
-- Run: sqlite3 ops.db < sql/05_vs_company.sql

-- A. Reliable stores above the all-order cluster rate in Period 2
WITH company AS (
    SELECT COUNT(*) AS orders,
           SUM(status = 'cancelled') AS cancelled
    FROM orders
    WHERE order_date BETWEEN '2026-10-01' AND '2026-11-30'
),
store_counts AS (
    SELECT s.store_code, s.store_name,
           COUNT(o.order_id) AS orders,
           SUM(o.status = 'cancelled') AS cancelled
    FROM orders o
    JOIN stores s ON o.store_code = s.store_code
    WHERE o.order_date BETWEEN '2026-10-01' AND '2026-11-30'
    GROUP BY s.store_code, s.store_name
    HAVING COUNT(o.order_id) >= 20
)
SELECT s.store_code, s.store_name, s.orders, s.cancelled,
       ROUND(100.0 * s.cancelled / s.orders, 1) AS store_rate_pct,
       ROUND(100.0 * c.cancelled / NULLIF(c.orders, 0), 1) AS company_rate_pct
FROM store_counts s
CROSS JOIN company c
WHERE 1.0 * s.cancelled / s.orders > 1.0 * c.cancelled / NULLIF(c.orders, 0)
ORDER BY store_rate_pct DESC, s.store_name;
```

## sql/06_never_ordered.sql

```sql
-- 06_never_ordered.sql
-- Question: How many registered customers have never placed an order?
-- Must do: demonstrate the NOT IN issue and correct it using NOT EXISTS.
-- Run: sqlite3 ops.db < sql/06_never_ordered.sql

-- A. Original NOT IN count (incorrect when the subquery contains NULL)
SELECT COUNT(*) AS not_in_count
FROM customers
WHERE customer_id NOT IN (
    SELECT customer_id
    FROM orders
);

-- B. Why it differs: NULL customer IDs in the order extract
SELECT COUNT(*) AS null_customer_id_orders
FROM orders
WHERE customer_id IS NULL;
-- A NULL in the NOT IN subquery makes unmatched comparisons UNKNOWN.

-- C. Correct count of registered customers without any matching order
SELECT COUNT(*) AS never_ordered_count
FROM customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.customer_id = c.customer_id
);

-- D. Registered customers who never ordered
SELECT c.customer_id, c.customer_name
FROM customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.customer_id = c.customer_id
)
ORDER BY c.customer_id;
```

## sql/07_high_spenders.sql

```sql
-- 07_high_spenders.sql
-- Question: Which registered customers spent more than the average delivered spend?
-- Must do: calculate spending per customer using delivered orders only and a table subquery.
-- Run: sqlite3 ops.db < sql/07_high_spenders.sql

-- A. Average delivered spend among registered customers with at least one delivered order
SELECT COUNT(*) AS registered_customers_with_delivery,
       ROUND(AVG(spend.delivered_spend_inr), 2) AS average_delivered_spend_inr
FROM (
    SELECT c.customer_id,
           SUM(o.order_value) AS delivered_spend_inr
    FROM customers c
    JOIN orders o ON o.customer_id = c.customer_id
    WHERE o.status = 'delivered'
    GROUP BY c.customer_id
) AS spend;

-- B. Customers above the unrounded average delivered spend
WITH delivered_spend AS (
    SELECT c.customer_id, c.customer_name,
           COUNT(o.order_id) AS delivered_orders,
           SUM(o.order_value) AS delivered_spend_inr
    FROM customers c
    JOIN orders o ON o.customer_id = c.customer_id
    WHERE o.status = 'delivered'
    GROUP BY c.customer_id, c.customer_name
)
SELECT customer_id, customer_name, delivered_orders, delivered_spend_inr
FROM delivered_spend
WHERE delivered_spend_inr > (
    SELECT AVG(delivered_spend_inr)
    FROM (SELECT delivered_spend_inr FROM delivered_spend) AS spend
)
ORDER BY delivered_spend_inr DESC, customer_id;

-- C. Count of customers above the average
WITH delivered_spend AS (
    SELECT c.customer_id,
           SUM(o.order_value) AS delivered_spend_inr
    FROM customers c
    JOIN orders o ON o.customer_id = c.customer_id
    WHERE o.status = 'delivered'
    GROUP BY c.customer_id
)
SELECT COUNT(*) AS high_spender_count
FROM delivered_spend
WHERE delivered_spend_inr > (
    SELECT AVG(delivered_spend_inr)
    FROM (SELECT delivered_spend_inr FROM delivered_spend) AS spend
);
```

## sql/08_extra_facts.sql

```sql
-- 08_extra_facts.sql
-- Question: What additional evidence is required for the fact sheet?
-- Must do: use the exact period, group size, denominator and NULL handling rules.
-- Run: sqlite3 ops.db < sql/08_extra_facts.sql

-- A. Mean website orders per reliable Dark Store, in each period
-- Reliability uses all orders at each store, not just website orders.
WITH dark_store_counts AS (
    SELECT CASE WHEN o.order_date <= '2026-09-30' THEN 'Period 1'
                ELSE 'Period 2' END AS period,
           s.store_code,
           COUNT(*) AS all_orders,
           SUM(CASE WHEN c.sign_up_channel = 'website' THEN 1 ELSE 0 END) AS website_orders
    FROM orders o
    JOIN stores s ON o.store_code = s.store_code
    LEFT JOIN customers c ON o.customer_id = c.customer_id
    WHERE s.store_type = 'Dark Store'
      AND o.order_date BETWEEN '2026-08-01' AND '2026-11-30'
    GROUP BY period, s.store_code
    HAVING COUNT(*) >= 20
)
SELECT period, COUNT(*) AS reliable_dark_stores,
       ROUND(AVG(website_orders), 2) AS mean_website_orders
FROM dark_store_counts
GROUP BY period
ORDER BY period;

-- B. Vijayawada Central website sign-ups versus all other orders
SELECT CASE WHEN o.order_date <= '2026-09-30' THEN 'Period 1'
            ELSE 'Period 2' END AS period,
       CASE WHEN c.sign_up_channel = 'website' THEN 'website'
            ELSE 'other orders' END AS order_group,
       COUNT(*) AS orders,
       SUM(o.status = 'cancelled') AS cancelled,
       ROUND(100.0 * SUM(o.status = 'cancelled') / COUNT(*), 1) AS rate_pct
FROM orders o
JOIN stores s ON o.store_code = s.store_code
LEFT JOIN customers c ON o.customer_id = c.customer_id
WHERE s.store_name = 'Vijayawada Central'
  AND o.order_date BETWEEN '2026-08-01' AND '2026-11-30'
GROUP BY period, order_group
ORDER BY period, order_group DESC;

-- C. Period 2 outside Dark Store website orders (include unregistered buyers)
SELECT COUNT(*) AS orders,
       SUM(o.status = 'cancelled') AS cancelled,
       ROUND(100.0 * SUM(o.status = 'cancelled') / COUNT(*), 1) AS rate_pct
FROM orders o
JOIN stores s ON o.store_code = s.store_code
LEFT JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_date BETWEEN '2026-10-01' AND '2026-11-30'
  AND NOT (s.store_type = 'Dark Store'
           AND COALESCE(c.sign_up_channel, '') = 'website');

-- D. Period 2 Dark Store website cancelled value and its share of all cancelled value
WITH cancelled_value AS (
    SELECT SUM(o.order_value) AS total_cancelled_value_inr,
           SUM(CASE WHEN s.store_type = 'Dark Store'
                         AND c.sign_up_channel = 'website'
                    THEN o.order_value ELSE 0 END) AS dark_website_value_inr
    FROM orders o
    JOIN stores s ON o.store_code = s.store_code
    LEFT JOIN customers c ON o.customer_id = c.customer_id
    WHERE o.status = 'cancelled'
      AND o.order_date BETWEEN '2026-10-01' AND '2026-11-30'
)
SELECT total_cancelled_value_inr, dark_website_value_inr,
       ROUND(100.0 * dark_website_value_inr /
             NULLIF(total_cancelled_value_inr, 0), 1) AS share_pct
FROM cancelled_value;

-- E. Opening dates and order counts for stores below the line in each period
WITH periods(period, date_from, date_to) AS (
    VALUES ('Period 1', '2026-08-01', '2026-09-30'),
           ('Period 2', '2026-10-01', '2026-11-30')
)
SELECT p.period, s.store_code, s.store_name, s.date_opened,
       COUNT(o.order_id) AS orders,
       SUM(CASE WHEN o.status = 'cancelled' THEN 1 ELSE 0 END) AS cancelled
FROM stores s
CROSS JOIN periods p
LEFT JOIN orders o ON o.store_code = s.store_code
    AND o.order_date BETWEEN p.date_from AND p.date_to
GROUP BY p.period, s.store_code, s.store_name, s.date_opened
HAVING COUNT(o.order_id) < 20
ORDER BY p.period, s.store_code;

-- F. Mean rating for rated delivered orders only, by period
SELECT CASE WHEN order_date <= '2026-09-30' THEN 'Period 1'
            ELSE 'Period 2' END AS period,
       COUNT(rating) AS rated_delivered_orders,
       ROUND(AVG(rating), 2) AS mean_rating
FROM orders
WHERE status = 'delivered'
  AND rating BETWEEN 1 AND 5
  AND order_date BETWEEN '2026-08-01' AND '2026-11-30'
GROUP BY period
ORDER BY period;

-- G. Cancelled orders that have a delivery date
SELECT COUNT(*) AS cancelled_with_delivery_date
FROM orders
WHERE status = 'cancelled'
  AND delivery_date IS NOT NULL
  AND TRIM(delivery_date) <> '';

-- H. Scope: store roster versus stores and cities that recorded orders
SELECT (SELECT COUNT(*) FROM stores) AS listed_stores,
       (SELECT COUNT(DISTINCT city) FROM stores) AS listed_cities,
       COUNT(DISTINCT store_code) AS active_stores,
       COUNT(DISTINCT city) AS active_cities,
       MIN(order_date) AS date_from,
       MAX(order_date) AS date_to
FROM orders
WHERE order_date BETWEEN '2026-08-01' AND '2026-11-30';
```
