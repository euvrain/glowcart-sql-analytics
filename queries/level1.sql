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
--aov: from users, per acqusition_channel, find the avg amount ppl spend per order.
--for each order id, combine total spent using sum(unnit_price*quanity), and have that sum count for one order
--combine the sum of all orders and divide by completed orders
--first in order_items get the revnue, then join products on product id then join orders on order id(status)
with hold as(select order_id,sum(unit_price*quantity) as revenue from order_items group by order_id)
select u.acquisition_channel, round(avg(h.revenue),2) as avg_value from hold h
join orders o on o.order_id=h.order_id
join users u on o.user_id=u.user_id
where o.status='completed' and u.is_test_account=0
group by u.acquisition_channel order by avg_value desc;



-- 1.5 % returned and % cancelled / 반품 비율과 취소 비율
-- % returned: the amoutn of orders returns out of all orders
-- % cancelled: the amoutn of orders cancelled out of all orders

select round(100.00*sum(case when o.status='returned' then 1 else 0 end)/count(*),2) as returned_percent, round(100.00*sum(case when o.status='cancelled' then 1 else 0 end)/count(*),2) as cencelled_percent
from orders o
join users u on u.user_id=o.user_id
where u.is_test_account=0
