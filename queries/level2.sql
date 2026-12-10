-- Level 2: CTEs, CASE, and funnels / CTE, CASE, 퍼널
-- Name: Taylor McDonald


-- 2.1 Purchase funnel (session level) / 구매 퍼널 (세션 단위)
-- Question: How many sessions had a product view, an add to cart, a checkout start,
-- and a purchase? Show the conversion rate from each step to the next.
-- 질문: 제품 조회, 장바구니 담기, 결제 시작, 구매가 있었던 세션 수는?
-- 각 단계에서 다음 단계로의 전환율도 표시.


-- 2.2 Funnel by device / 기기별 퍼널
-- Question: Break the funnel from 2.1 down by device. Where does mobile lose
-- the most people compared to desktop?
-- 질문: 2.1의 퍼널을 기기별로 나누기. 데스크톱과 비교했을 때 모바일은 어느 단계에서
-- 가장 많이 이탈하나요?


-- 2.3 Monthly revenue and month-over-month growth / 월별 매출과 전월 대비 성장률
-- Question: Show revenue for every month and the month-over-month growth %.
-- 질문: 월별 매출과 전월 대비 성장률(%) 표시.


-- 2.4 Revenue and average discount by discount code / 할인 코드별 매출과 평균 할인
-- Question: How much revenue came from orders that used each discount code
-- (including no code)? What is the average discount given per order for each code?
-- Hint: compare unit_price to products.price.
-- 질문: 각 할인 코드별 (코드 없음 포함) 매출은? 코드별 주문당 평균 할인 금액은?
-- 힌트: unit_price와 products.price 비교.
