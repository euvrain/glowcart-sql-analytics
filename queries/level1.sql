-- Level 1: Warm-up
-- Name: Taylor McDonald

-- 1.1 Signups per month in 2025 / 2025년 월별 가입자 수
-- Insight: Signups grew steadily through 2025, from 578 in January to 1,494
-- in December (about 2.6x), with the biggest jump in November and December.
-- With only one year of data, we can't yet tell if the holiday spike repeats yearly.
SELECT strftime('%m', signup_date) as month, count(*) as Signups_per_month
FROM users
Where strftime('%Y',signup_date) = '2025' and is_test_account=0
group by month
ORDER BY month




-- 1.2 Total 2025 revenue / 2025년 총 매출


-- 1.3 Top 5 products by revenue / 매출 상위 5개 제품


-- 1.4 AOV by acquisition channel / 유입 경로별 AOV


-- 1.5 % returned and % cancelled / 반품 비율과 취소 비율

