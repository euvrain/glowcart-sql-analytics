# Glowcart Question Set / 글로우카트 문제 세트

**How this works / 진행 방법**
1. Do one level at a time. Write each query in `queries/levelN.sql`. / 한 레벨씩 진행. 쿼리는 `queries/levelN.sql`에 작성.
2. Paste your query **and** your result into chat. I review it like an interviewer would: correctness, edge cases, readability. / 쿼리**와** 결과를 채팅에 붙여넣기. 면접관처럼 리뷰해 드려요: 정확성, 엣지 케이스, 가독성.
3. Fix, then move on. Levels 4 and 5 are the ones that look like real Product Analytics interviews. / 수정 후 다음 단계로. 레벨 4, 5가 실제 Product Analytics 면접과 비슷해요.

---

## Level 1: Warm-up (SELECT, WHERE, GROUP BY, JOIN) / 워밍업

**1.1** How many users signed up in each month of 2025?
2025년 각 월별 가입자 수는?


**1.2** What was Glowcart's total revenue in 2025?
2025년 글로우카트의 총 매출은?

**1.3** Which 5 products earned the most revenue? Show product name, category, and revenue.
매출이 가장 높은 제품 5개는? 제품명, 카테고리, 매출 표시.

**1.4** What is the AOV (average order value) for each acquisition channel?
유입 경로별 평균 주문 금액(AOV)은?

**1.5** What percent of all orders were returned, and what percent were cancelled?
전체 주문 중 반품 비율과 취소 비율은 각각 몇 %?

---

## Level 2: CTEs, CASE, and funnels / CTE, CASE, 퍼널

**2.1** Build the purchase funnel at the **session** level: how many sessions had a product view, an add to cart, a checkout start, and a purchase? Show the conversion rate from each step to the next.
**세션** 단위로 구매 퍼널 만들기: 제품 조회, 장바구니 담기, 결제 시작, 구매가 있었던 세션 수는? 각 단계에서 다음 단계로의 전환율도 표시.

**2.2** Break the funnel from 2.1 down by device. Where does mobile lose the most people compared to desktop?
2.1의 퍼널을 기기별로 나누기. 데스크톱과 비교했을 때 모바일은 어느 단계에서 가장 많이 이탈하나요?

**2.3** Show revenue for every month and the month-over-month growth %.
월별 매출과 전월 대비 성장률(%) 표시.

**2.4** How much revenue came from orders that used each discount code (including no code)? What is the average discount given per order for each code? (Hint: compare `unit_price` to `products.price`.)
각 할인 코드별 (코드 없음 포함) 매출은? 코드별 주문당 평균 할인 금액은? (힌트: `unit_price`와 `products.price` 비교)

---

## Level 3: Window functions and cohorts / 윈도우 함수와 코호트

**3.1** For each category, find the top 3 products by revenue. (Use `ROW_NUMBER` or `RANK`. Do you know the difference?)
카테고리별 매출 상위 3개 제품 찾기. (`ROW_NUMBER` 또는 `RANK` 사용. 차이를 알고 있나요?)

**3.2** Show daily revenue and a running total for November and December.
11월, 12월의 일별 매출과 누적 매출 표시.

**3.3** For users who bought at least once: how many days on average between signup and first completed order? Break it down by acquisition channel.
한 번 이상 구매한 사용자 기준: 가입부터 첫 구매(완료된 주문)까지 평균 며칠? 유입 경로별로 나누기.

**3.4** Monthly signup cohorts: for each signup month, what % of users made a completed purchase in month 0, month 1, month 2, and month 3 after signup?
월별 가입 코호트: 각 가입 월에 대해, 가입 후 0, 1, 2, 3개월 차에 구매(완료)한 사용자 비율은?

---

## Level 4: Product analytics (interview style) / 프로덕트 분석 (면접 스타일)

**4.1** **Repeat purchase rate**: of users with at least one completed order, what % placed 2 or more? Compare across acquisition channels. Which channel should marketing spend more on, and why?
**재구매율**: 완료된 주문이 1건 이상인 사용자 중 2건 이상 주문한 비율은? 유입 경로별 비교. 마케팅 예산을 어느 채널에 더 써야 할까요, 그리고 왜?

**4.2** **A/B test**: the `checkout_redesign` experiment changed the checkout page. Compare `control` vs `treatment` on checkout-to-purchase conversion (sessions with `begin_checkout` that also had `purchase`). Report sample size and conversion rate for each group.
**A/B 테스트**: `checkout_redesign` 실험은 결제 페이지를 바꿨어요. 결제 시작에서 구매로의 전환율을 `control`과 `treatment`로 비교하기. 그룹별 샘플 크기와 전환율 보고.

**4.3** Take your numbers from 4.2 into Python and run a two-proportion z-test. Is the result statistically significant? Would you ship the new checkout?
4.2의 숫자로 파이썬에서 두 비율 z-검정 실행. 통계적으로 유의한가요? 새 결제 페이지를 출시하시겠어요?

**4.4** Black Friday week was Nov 24 to Nov 30. Compared to the average week in October, how did sessions, conversion rate, and AOV change? Which one drove the revenue jump the most?
블랙프라이데이 주간은 11월 24일 ~ 30일이었어요. 10월 평균 주와 비교해서 세션 수, 전환율, AOV는 어떻게 변했나요? 매출 증가를 가장 크게 이끈 건 어느 것?

---

## Level 5: The report / 보고서

Write `REPORT.md` for Glowcart's head of growth. One page. Three findings, each backed by a query result and one chart, and three recommendations. Write it for someone who doesn't know SQL.
글로우카트 성장 총괄을 위한 `REPORT.md` 작성. 1페이지. 쿼리 결과와 차트 1개로 뒷받침된 발견 3개, 그리고 추천 3개. SQL을 모르는 사람을 위해 작성.

This is the part that turns the exercise into a portfolio project.
이 부분이 연습을 포트폴리오 프로젝트로 바꿔주는 부분이에요.
