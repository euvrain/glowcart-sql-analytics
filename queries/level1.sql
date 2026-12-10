-- Level 1: Warm-up
-- Name: Taylor McDonald

-- 1.1 Signups per month in 2025 / 2025년 월별 가입자 수
-- Insight: Signups grew steadily through 2025, from 578 in January to 1,494
-- in December (about 2.6x), with the biggest jump in November and December.
-- With only one year of data, we can't yet tell if the holiday spike repeats yearly.
SELECT
    strftime('%Y-%m', u.signup_date) AS signup_month,
    COUNT(*)                         AS signups
FROM users u
WHERE strftime('%Y', u.signup_date) = '2025'
  AND u.is_test_account = 0
GROUP BY signup_month
ORDER BY signup_month;

-- 1.2 Total 2025 revenue / 2025년 총 매출
-- Insight: 2025 revenue was $215,458.66 (completed orders, excluding test accounts).
-- Leaving out quantity, the status filter, or the test-account filter gives anywhere
-- from about $202K to $250K, so the exact revenue definition matters.
SELECT
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS total_revenue_2025
FROM order_items oi
JOIN orders o ON o.order_id = oi.order_id
JOIN users  u ON u.user_id  = o.user_id
WHERE strftime('%Y', o.order_date) = '2025'
  AND o.status = 'completed'
  AND u.is_test_account = 0;

-- 1.3 Top 5 products by revenue / 매출 상위 5개 제품
-- Insight: Shea Body Butter ($53,754.70) earns more than double the #2 product,
-- Gentle Cleanser ($25,258.59), so revenue depends heavily on one product.

WITH product_revenue AS (
    -- One row per product: its total revenue from completed orders
    SELECT
        p.product_id,
        p.category,
        p.product_name,
        ROUND(SUM(oi.quantity * oi.unit_price), 2) AS revenue
    FROM order_items oi
    JOIN orders   o ON o.order_id   = oi.order_id
    JOIN users    u ON u.user_id    = o.user_id
    JOIN products p ON p.product_id = oi.product_id
    WHERE o.status = 'completed'
      AND u.is_test_account = 0
    GROUP BY p.product_id, p.category, p.product_name
)

SELECT
    category,
    product_name,
    revenue,
    RANK() OVER (ORDER BY revenue DESC) AS revenue_rank
FROM product_revenue
ORDER BY revenue_rank
LIMIT 5;

-- 1.4 AOV by acquisition channel / 유입 경로별 AOV
-- Plan: for each order, sum quantity * unit_price so each order counts once,
-- then average those order totals per acquisition channel (completed orders only).
-- Insight: AOV is similar across channels, from $50.54 (organic) to $54.38 (email),
-- a gap of only about $4. Channels differ little in how much people spend per order.

WITH order_totals AS (
    -- One row per order: the total value of that order
    SELECT
        oi.order_id,
        SUM(oi.quantity * oi.unit_price) AS order_value
    FROM order_items oi
    GROUP BY oi.order_id
)

SELECT
    u.acquisition_channel,
    ROUND(AVG(ot.order_value), 2) AS aov
FROM order_totals ot
JOIN orders o ON o.order_id = ot.order_id
JOIN users  u ON u.user_id  = o.user_id
WHERE o.status = 'completed'
  AND u.is_test_account = 0
GROUP BY u.acquisition_channel
ORDER BY aov DESC;

-- 1.5 % returned and % cancelled / 반품 비율과 취소 비율
-- Plan: keep all orders, count returned and cancelled ones with SUM(CASE WHEN ...),
-- and divide each by the total number of orders.
-- Insight: 6.79% of orders were returned and 4.73% were cancelled, so about 11.5%
-- of orders (roughly 1 in 9) never become kept revenue.
SELECT
    ROUND(100.0 * SUM(CASE WHEN o.status = 'returned'  THEN 1 ELSE 0 END) / COUNT(*), 2) AS pct_returned,
    ROUND(100.0 * SUM(CASE WHEN o.status = 'cancelled' THEN 1 ELSE 0 END) / COUNT(*), 2) AS pct_cancelled
FROM orders o
JOIN users u ON u.user_id = o.user_id
WHERE u.is_test_account = 0;
