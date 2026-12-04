# Glowcart: E-commerce SQL Analytics
# 글로우카트: 이커머스 SQL 분석 프로젝트

Glowcart is a fictional online beauty store. This database holds one full year (2025) of its users, browsing sessions, click events, orders, and an A/B test. Your job: answer real business questions with SQL, then write up what you found.

글로우카트는 가상의 온라인 뷰티 쇼핑몰이에요. 이 데이터베이스에는 2025년 1년치 사용자, 방문 세션, 클릭 이벤트, 주문, 그리고 A/B 테스트 데이터가 들어있어요. 목표: SQL로 실제 비즈니스 질문에 답하고, 발견한 내용을 보고서로 정리하기.

> The data is synthetic (generated), but built to behave like real company data, quirks included.
> 데이터는 생성된 합성 데이터지만, 실제 회사 데이터처럼 문제점까지 포함되도록 만들었어요.

---

## Setup / 설정 (Mac)

**Option A: Terminal (already installed) / 터미널 (이미 설치됨)**

```bash
cd shop-analytics
sqlite3 glowcart.db
```
Then inside sqlite, turn on readable output / sqlite 안에서 보기 좋게 출력 설정:
```
.headers on
.mode box
.tables
```
Run a saved query file / 저장한 쿼리 파일 실행: `.read queries/level1.sql`

**Option B: GUI (recommended for learning) / GUI (학습용 추천)**
Download **DB Browser for SQLite** (free), then File > Open Database > `glowcart.db`, and use the "Execute SQL" tab.
**DB Browser for SQLite** (무료) 다운로드 후, File > Open Database > `glowcart.db`, "Execute SQL" 탭 사용.

**Option C: Python**
```python
import sqlite3, pandas as pd
con = sqlite3.connect("glowcart.db")
pd.read_sql("SELECT * FROM orders LIMIT 5", con)
```

The `data/` folder has every table as a CSV, and `schema.sql` works in PostgreSQL too, so you can move to Postgres later.
`data/` 폴더에 모든 테이블이 CSV로 있고, `schema.sql`은 PostgreSQL에서도 작동해서 나중에 Postgres로 옮길 수 있어요.

---

## Tables / 테이블

| Table | Rows | One row = |
|---|---|---|
| `users` | 10,000 | one registered customer / 가입한 고객 1명 |
| `products` | 50 | one product / 제품 1개 |
| `sessions` | 48,156 | one visit to the site / 사이트 방문 1회 |
| `events` | 166,642 | one click event inside a session / 세션 내 클릭 이벤트 1개 |
| `orders` | 4,779 | one order / 주문 1건 |
| `order_items` | 5,797 | one product within an order / 주문 안의 제품 1개 |
| `experiment_assignments` | 3,608 | one user's A/B test group / 사용자 1명의 A/B 테스트 그룹 |

### `users`
| Column | Type | Notes |
|---|---|---|
| `user_id` | int | primary key |
| `signup_date` | timestamp | when they created an account / 가입 시간 |
| `country` | text | US, CA, GB, KR, AU, DE |
| `acquisition_channel` | text | how they first found us: `organic`, `paid_search`, `paid_social`, `referral`, `email` / 처음 유입된 경로 |
| `is_test_account` | int | 1 = internal QA account / 내부 QA 계정 |

### `products`
| Column | Type | Notes |
|---|---|---|
| `product_id` | int | primary key |
| `product_name` | text | |
| `category` | text | Skincare, Makeup, Haircare, Fragrance, Body, Tools |
| `price` | numeric | list price / 정가 |
| `cost` | numeric | what Glowcart pays for it / 원가 |

### `sessions`
| Column | Type | Notes |
|---|---|---|
| `session_id` | int | primary key |
| `user_id` | int | FK to `users` |
| `session_start` | timestamp | |
| `device` | text | `mobile`, `desktop`, `tablet` |
| `traffic_source` | text | where this visit came from / 이번 방문의 유입 경로 |

### `events`
| Column | Type | Notes |
|---|---|---|
| `event_id` | int | primary key |
| `session_id` | int | FK to `sessions` |
| `user_id` | int | FK to `users` |
| `event_type` | text | `view_product` > `add_to_cart` > `begin_checkout` > `purchase` |
| `product_id` | int | filled for `view_product` and `add_to_cart`, NULL otherwise |
| `event_time` | timestamp | |

### `orders`
| Column | Type | Notes |
|---|---|---|
| `order_id` | int | primary key |
| `user_id` | int | FK to `users` |
| `order_date` | timestamp | |
| `status` | text | `completed`, `returned`, `cancelled` |
| `discount_code` | text | `WELCOME10`, `SAVE15`, `BF25`, or NULL |

### `order_items`
| Column | Type | Notes |
|---|---|---|
| `order_id` | int | FK to `orders` |
| `product_id` | int | FK to `products` |
| `quantity` | int | |
| `unit_price` | numeric | price actually paid per unit, after discount / 할인 적용 후 실제 단가 |

### `experiment_assignments`
| Column | Type | Notes |
|---|---|---|
| `user_id` | int | FK to `users` |
| `experiment_name` | text | `checkout_redesign` |
| `variant` | text | `control` (old checkout page) or `treatment` (new checkout page) |
| `assigned_at` | timestamp | when the user entered the test / 테스트에 배정된 시간 |

The `checkout_redesign` test ran from **2025-09-01 to 2025-10-31**.
`checkout_redesign` 테스트 기간: **2025년 9월 1일 ~ 10월 31일**.

---

## Definitions / 정의

- **Revenue / 매출** = `SUM(quantity * unit_price)` from **completed** orders only.
- **AOV (average order value) / 평균 주문 금액** = revenue / number of completed orders.
- **Conversion rate / 전환율** = sessions that reached a step / sessions that reached the previous step.

## Heads up / 주의

Like real company data, this database has a few quirks that will quietly give you wrong answers if you don't catch them. Finding them is part of the exercise.
실제 회사 데이터처럼, 이 DB에는 눈치채지 못하면 조용히 틀린 답을 만드는 함정이 몇 개 있어요. 그걸 찾는 것도 과제의 일부예요.

## SQLite cheat sheet / SQLite 치트시트

| Need | SQLite | PostgreSQL |
|---|---|---|
| Year-month / 연-월 | `strftime('%Y-%m', order_date)` | `TO_CHAR(order_date, 'YYYY-MM')` |
| Start of month / 월초 | `date(order_date, 'start of month')` | `DATE_TRUNC('month', order_date)` |
| Days between / 날짜 차이 | `julianday(b) - julianday(a)` | `b::date - a::date` |
| Avoid integer division / 정수 나눗셈 방지 | `x * 1.0 / y` | `x::numeric / y` |
| Round / 반올림 | `ROUND(x, 2)` | `ROUND(x::numeric, 2)` |

Window functions (`ROW_NUMBER`, `LAG`, `SUM() OVER`) and CTEs (`WITH`) work in both.
윈도우 함수와 CTE(`WITH`)는 둘 다 지원돼요.
